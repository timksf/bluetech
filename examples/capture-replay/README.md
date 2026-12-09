# Capture and replay

## Build

Run from this directory on x86-64 Linux, inside `nix develop path:./nix --accept-flake-config`. For a
standalone copy, set BLUETECH to the absolute path of the library checkout. The FPGA target uses the host's
vivado on PATH.

| Build      | Command                                     | Output directory                                 |
|------------|---------------------------------------------|--------------------------------------------------|
| Artix-7    | `make -C hdl vivado_tcl`                    | hdl/build/xilinx/series7/CaptureReplay/          |
| SG13G2     | `make -C hdl librelane TECH=ihp/sg13g2`     | hdl/build/ihp/sg13g2/asic/runs/layout/final/     |
| SG13CMOS5L | `make -C hdl librelane TECH=ihp/sg13cmos5l` | hdl/build/ihp/sg13cmos5l/asic/runs/layout/final/ |

## Results

### Artix-7

![Artix-7 placement](docs/artix7-placement.png)

### ASIC

| Metric | SG13G2 | SG13CMOS5L |
|---|---:|---:|
| Die area (mm²) | 0.512 | 0.512 |
| Standard cells | 481 | 502 |
| Standard-cell area (µm²) | 6,207.06 | 6,281.45 |
| SRAM macros | 2 | 2 |
| Signal pads | 14 | 14 |
| Routed wire length (mm) | 28.167 | 31.437 |
| Routing vias | 3,593 | 3,504 |
| Detailed-router DRC errors | 0 | 0 |
| Unconnected pad supply pins | 56 | 56 |

#### SG13G2

![SG13G2 routed layout](docs/sg13g2.png)

#### SG13CMOS5L

![SG13CMOS5L routed layout](docs/sg13cmos5l.png)
