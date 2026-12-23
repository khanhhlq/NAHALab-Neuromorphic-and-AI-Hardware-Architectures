# Golden Reference & Test Vectors

Run:
```bash
python golden_ref.py --outdir .
```
Defaults: 8x8x4 IFM, 4 output channels, signed INT8, seed 20261025, Q_SHIFT=3.

Files:
- `ifm_data.mem`: IFM bytes, HWC/pixel-major.
- `dw_weight_data.mem`: 36 DW weight bytes, channel-major then 3x3 row-major taps.
- `pw_weight_data.mem`: 16 PW weight bytes, output-channel-major.
- `weight_data.mem`: combined weights; DW weights first, then PW weights.
- `expected_ofm.mem`: 256 expected output bytes, pixel-major then output channel.
- `golden_metadata.txt`: parameters and packing details.

Each .mem line is one byte in two-digit hex, two's-complement for signed INT8, compatible with `$readmemh`.
Example: `ff` represents signed -1 when interpreted as `$signed(byte)`.

IMPORTANT: The current RTL's simple host interface loads DW and PW weights into separate memories, so the testbench should load `dw_weight_data.mem` and `pw_weight_data.mem` separately. `weight_data.mem` is provided as the combined deliverable requested.

Quantization exactly mirrors the current RTL: arithmetic right shift (no rounding), ReLU, clamp to [0,127] after DW and after PW. If you change RTL quantization, regenerate the vectors with the same `--q-shift`.
