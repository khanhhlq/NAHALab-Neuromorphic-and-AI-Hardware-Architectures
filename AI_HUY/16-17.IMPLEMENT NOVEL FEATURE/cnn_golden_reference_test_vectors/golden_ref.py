#!/usr/bin/env python3
"""
Golden reference for the simulation-first CNN accelerator baseline.

Memory layout matches cnn_accelerator_baseline.v:
  IFM: HWC packed, address = (pixel_index * CIN + channel)
  DW weights: address = channel * 9 + (ky * 3 + kx)
  PW weights: address = output_channel * CIN + input_channel
  OFM: HWC-like output packing, address = (pixel_index * COUT + output_channel)

Numeric behavior intentionally matches the current RTL:
  - signed INT8 inputs and weights
  - signed INT32 accumulation
  - arithmetic right shift by Q_SHIFT (no rounding)
  - ReLU and positive saturation to [0, 127]
  - quantization/ReLU after DW and again after PW
"""
from pathlib import Path
import argparse
import numpy as np

def quant_relu(x: int, shift: int) -> int:
    # Python right shift on negative integers is arithmetic, matching Verilog >>>.
    shifted = int(x) >> shift
    if shifted < 0:
        return 0
    return min(shifted, 127)

def depthwise_conv(ifm, dw_w, shift):
    h, w, cin = ifm.shape
    out = np.zeros((h, w, cin), dtype=np.int8)
    for y in range(h):
        for x in range(w):
            for c in range(cin):
                acc = 0
                for ky in range(3):
                    for kx in range(3):
                        iy, ix = y + ky - 1, x + kx - 1
                        if 0 <= iy < h and 0 <= ix < w:
                            acc += int(ifm[iy, ix, c]) * int(dw_w[c, ky, kx])
                out[y, x, c] = quant_relu(acc, shift)
    return out

def pointwise_conv(dw_out, pw_w, shift):
    h, w, cin = dw_out.shape
    cout = pw_w.shape[0]
    out = np.zeros((h, w, cout), dtype=np.int8)
    for y in range(h):
        for x in range(w):
            for oc in range(cout):
                acc = 0
                for ic in range(cin):
                    acc += int(dw_out[y, x, ic]) * int(pw_w[oc, ic])
                out[y, x, oc] = quant_relu(acc, shift)
    return out

def write_hex(path, values):
    """One 8-bit two's-complement hex byte per line; suitable for $readmemh."""
    with open(path, "w", encoding="ascii") as f:
        for value in np.asarray(values).reshape(-1):
            f.write(f"{int(value) & 0xFF:02x}\n")

def main():
    p = argparse.ArgumentParser()
    p.add_argument("--width", type=int, default=8)
    p.add_argument("--height", type=int, default=8)
    p.add_argument("--cin", type=int, default=4)
    p.add_argument("--cout", type=int, default=4)
    p.add_argument("--q-shift", type=int, default=3)
    p.add_argument("--seed", type=int, default=20261025)
    p.add_argument("--outdir", default=".")
    args = p.parse_args()

    if min(args.width, args.height, args.cin, args.cout) <= 0:
        p.error("width, height, cin and cout must be positive")
    if args.cin != 4 or args.cout != 4:
        p.error("This RTL baseline currently assumes CIN=4 and COUT=4 for its four-lane datapath.")
    if not 0 <= args.q_shift <= 31:
        p.error("--q-shift must be in [0, 31]")

    rng = np.random.default_rng(args.seed)
    h, w, cin, cout = args.height, args.width, args.cin, args.cout

    # Small signed values make arithmetic easy to inspect while exercising signs.
    ifm = rng.integers(-8, 9, size=(h, w, cin), dtype=np.int16).astype(np.int8)
    dw_w = rng.integers(-4, 5, size=(cin, 3, 3), dtype=np.int16).astype(np.int8)
    pw_w = rng.integers(-4, 5, size=(cout, cin), dtype=np.int16).astype(np.int8)

    dw_out = depthwise_conv(ifm, dw_w, args.q_shift)
    ofm = pointwise_conv(dw_out, pw_w, args.q_shift)

    outdir = Path(args.outdir)
    outdir.mkdir(parents=True, exist_ok=True)

    write_hex(outdir / "ifm_data.mem", ifm)
    write_hex(outdir / "dw_weight_data.mem", dw_w)
    write_hex(outdir / "pw_weight_data.mem", pw_w)
    # Combined file: DW weights first, then PW weights; convenient for a single artifact.
    write_hex(outdir / "weight_data.mem", np.concatenate([dw_w.reshape(-1), pw_w.reshape(-1)]))
    write_hex(outdir / "expected_ofm.mem", ofm)

    # Save readable signed-decimal metadata for reproducibility/debugging.
    with open(outdir / "golden_metadata.txt", "w", encoding="utf-8") as f:
        f.write("CNN Accelerator Golden Reference\n")
        f.write(f"seed={args.seed}\nwidth={w}\nheight={h}\ncin={cin}\ncout={cout}\nq_shift={args.q_shift}\n")
        f.write("IFM layout: pixel-major HWC, address=(pixel_index*CIN+channel)\n")
        f.write("DW weight layout: channel-major, address=channel*9+ky*3+kx\n")
        f.write("PW weight layout: output-channel-major, address=out_channel*CIN+in_channel\n")
        f.write("OFM layout: pixel-major, address=(pixel_index*COUT+out_channel)\n")
        f.write("Quantization: arithmetic right shift, ReLU, saturate to [0,127]; applied after DW and PW.\n")
        f.write("weight_data.mem order: all DW weights followed by all PW weights.\n")

    print(f"Generated vectors in: {outdir.resolve()}")
    print(f"IFM bytes: {ifm.size}; DW weight bytes: {dw_w.size}; PW weight bytes: {pw_w.size}; OFM bytes: {ofm.size}")
    print(f"Q_SHIFT={args.q_shift}; seed={args.seed}")
    print("First 16 expected OFM bytes (hex):", " ".join(f"{int(v)&255:02x}" for v in ofm.reshape(-1)[:16]))

if __name__ == "__main__":
    main()
