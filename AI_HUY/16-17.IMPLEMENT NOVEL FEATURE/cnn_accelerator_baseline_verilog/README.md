# CNN Accelerator Baseline — Verilog / Vivado

## Fixed configuration
- Spatial input: 8 x 8
- Input channels (Cin): 4
- Output channels (Cout): 4
- Depthwise convolution: 3 x 3, stride 1, zero padding 1
- Pointwise convolution: 1 x 1, reduction across Cin=4
- Signed INT8 inputs/weights; INT32 accumulation; INT8 output
- Four MAC lanes
- `Q_SHIFT=7` by default. The testbench overrides it to 0 for its all-zero-weight test.
- ReLU + positive INT8 saturation after each stage

## Files
- `mac4_int8.v`: four signed INT8 multipliers and an INT32 sum.
- `cnn_accelerator_baseline.v`: accelerator core and simple host loading/readback interface.
- `tb_cnn_accelerator_baseline.v`: smoke testbench.

## Vivado simulation
1. Create an RTL project and select a supported FPGA part (or use a simulation-only project).
2. Add `mac4_int8.v` and `cnn_accelerator_baseline.v` as Design Sources.
3. Add `tb_cnn_accelerator_baseline.v` as Simulation Source.
4. Set `tb_cnn_accelerator_baseline` as simulation top and run behavioral simulation.
5. Expected console line: `PASS: baseline completed; all output values are zero as expected.`

## Host interface
- `host_mem_sel=0`: write IFM at `host_addr`, packed HWC order: `(pixel_index * CIN + channel)`.
- `host_mem_sel=1`: write DW weights at `channel*9 + tap`, tap order row-major.
- `host_mem_sel=2`: write PW weights at `output_channel*CIN + input_channel`.
- Assert `host_we` for a clock edge while the accelerator is idle.
- Pulse `start` for one clock; wait for `done`.
- Read final OFM using `ofm_raddr`; packed order `(pixel_index*COUT + output_channel)`.

## Important limitations / next steps
This is a simulation-first teaching baseline, not yet a complete production accelerator.
1. The core uses fixed channel loops and internal arrays for clarity; synthesize and inspect inferred BRAM/LUTs before assuming a specific memory mapping.
2. The host read is combinational for easy testbench access. For a BRAM-oriented implementation, change it to synchronous read.
3. Current quantization is a simple arithmetic right shift followed by ReLU and saturation; it does not implement per-channel scale, zero-point, or rounding.
4. The design assumes `CIN=4`, `COUT=4` for its four-lane PW datapath. Keep those values at 4 unless you generalize the lane mapping.
5. `Q_SHIFT` must be selected for the numerical range of the chosen weights/model.
6. AXI DMA, AXI4-Stream, AXI-Lite control registers, ping-pong buffers, and overlap scheduling are intentionally deferred.
7. The baseline implementation is single-context and sequential across pixels/channels. Four lanes accelerate tap/channel reductions; it is not four output pixels per cycle.
