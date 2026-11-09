# BlueTech

Technology cell library for Bluespec. Portable cells with per-technology implementations, and
vendor primitives per FPGA family.

## Layout

```
BlueTech.mk                          makefile include for BSVTools projects
BlueXilinx.mk                        BlueTech.mk with TECH ?= xilinx/series7
common/                              TechCells, CellIfc, ClockWires, DiffClockAdapter
common/rtl/                          Verilog for generic oddr/iddr and the clock/reset wires
generic/                             behavioural implementation of every cell, TechInfo
xilinx/                              cells for all Xilinx families
xilinx/rtl/                          sync2_async_reg.v, rst_sync_async_reg.v
xilinx/primitives/                   bufg, bufgce, ibufds, iobuf, bscane2, jtag_sime2, glbl
xilinx/series7/                      TechInfo
xilinx/series7/primitives/           BlueXilinx, plle2_adv, idelaye2
xilinx/ultrascale_plus/              TechInfo
xilinx/ultrascale_plus/primitives/   BlueXilinx, mmcme4_adv
lattice/ecp5/                        TechInfo, cells
lattice/ecp5/primitives/             BlueLattice, dcca, bb, ilvds, delayf, ehxplll, jtagg
ihp/                                 sram_1p, sram_2p for both IHP processes (sg13g2_sram macros)
ihp/rtl/                             sram_1p_ihp.v, sram_2p_ihp.v macro selection
ihp/sg13g2/                          TechInfo, cells (sg13g2_stdcell, sg13g2_io)
ihp/sg13cmos5l/                      TechInfo, cells (sg13cmos5l_stdcell, sg13cmos5l_io)
icsprout55/                          TechInfo, cells (ics55_LLSC_H7CR, RVT)
test/                                tech_test_top, testbench, cells/<tech>.v port stubs
```

## Usage

```make
TECH := xilinx/series7
include path/to/bluetech/BlueTech.mk
```

| TECH                     | Type                    |
|--------------------------|-------------------------|
| `generic`                | behavioural (default)   |
| `xilinx/series7`         | FPGA                    |
| `xilinx/ultrascale_plus` | FPGA                    |
| `lattice/ecp5`           | FPGA                    |
| `ihp/sg13g2`             | ASIC                    |
| `ihp/sg13cmos5l`         | ASIC                    |
| `icsprout55`             | ASIC                    |

Valid TECH values are the folders containing `TechInfo.bsv`.

bsc search path, in order (example `TECH=xilinx/series7`):

```
xilinx/series7  xilinx/series7/primitives  xilinx  xilinx/primitives  generic  common
```

A package is taken from the first folder that contains it.

Defines: `-D TECH_<LEVEL>` per TECH level, `/` replaced by `_`, upper case
(`TECH_XILINX_SERIES7`, `TECH_XILINX`; `TECH_IHP_SG13G2`).

`TechInfo::tech_name` is the TECH string.

On a TECH change within one `BUILDDIR`, all `.bo` files in it are marked outdated.

```bsv
import TechCells :: *;     // cells, CellIfc, TechInfo
import BlueXilinx :: *;    // primitives of the selected Xilinx family, ClockWires, DiffClockAdapter
import BlueLattice :: *;   // primitives of the selected Lattice family, ClockWires, DiffClockAdapter
```

`TechCells` exports the cell modules only; `*_raw` wrappers are not exported. `BlueXilinx` and
`BlueLattice` exist once per family and export only that family's primitives.

## Cells

| Module                                              | generic                    | xilinx            | lattice/ecp5 | ihp/sg13g2        | ihp/sg13cmos5l    | icsprout55  |
|-----------------------------------------------------|----------------------------|-------------------|--------------|-------------------|-------------------|-------------|
| `buffer(Bit#(n))`                                   | wire                       |                   |              | `buf_1`           | `buf_1`           | `BUFX1H7R`  |
| `flop(reset_val)`, async reset                      | `mkRegA`                   |                   |              |                   |                   |             |
| `sync2_from_cc(d_clk)`, `sync2_to_cc(s_clk, s_rst)` | `SyncBit` per bit          | `ASYNC_REG` flops |              |                   |                   |             |
| `rst_sync(rst)`                                     | `mkAsyncReset`, 2 stages   | `ASYNC_REG` flops |              |                   |                   |             |
| `clk_buf(clk)`                                      | pass through               | `BUFG`            | `DCCA`       |                   |                   |             |
| `clk_inv(clk)`                                      | `ClockInverter`            |                   |              | `inv_1`           | `inv_1`           | `INVX1H7R`  |
| `clk_gate`                                          | `GatedClock`               | `BUFGCE`          | `DCCA`       | `lgcp_1`          | `lgcp_1`          | `ICGX1H7R`  |
| `clk_mux2(clk0, clk1)`                              | `ClockMux`                 | `BUFGMUX`         |              | `mux2_1`          | `mux2_1`          | `MUX2X1H7R` |
| `clk_diff_in(clk_p, clk_n)`                         | positive leg               | `IBUFDS`          | `ILVDS`      |                   |                   |             |
| `clk_out(clk)`                                      | `oddr` with rise 1, fall 0 |                   |              |                   |                   |             |
| `oddr`                                              | `oddr_generic.v`           | `ODDR` / `ODDRE1` | `ODDRX1F`    |                   |                   |             |
| `iddr(d)`                                           | `iddr_generic.v`           | `IDDR` / `IDDRE1` | `IDDRX1F`    |                   |                   |             |
| `in_buf(Bit#(n))`                                   | wire                       |                   |              | `IOPadIn`         | `IOPadIn`         |             |
| `out_buf(Bit#(n))`                                  | wire                       |                   |              | `IOPadOut4mA`     | `IOPadOut4mA`     |             |
| `io_buf`                                            | `TriState`                 | `IOBUF`           | `BB`         | `IOPadInOut4mA`   | `IOPadInOut4mA`   |             |
| `diff_in(Bit#(n) p, Bit#(n) n)`                     | positive leg               | `IBUFDS`          | `ILVDS`      |                   |                   |             |
| `diff_out(Bit#(n))`                                 | `d`, `~d`                  | `OBUFDS`          | `OLVDS`      |                   |                   |             |
| `sram_1p`                                           | `mkBRAMCore1`              |                   |              | `RM_IHPSG13_1P_*` | `RM_IHPSG13_1P_*` |             |
| `sram_2p`                                           | `mkBRAMCore2`              |                   |              | `RM_IHPSG13_2P_*` | `RM_IHPSG13_2P_*` |             |

Empty entries use the generic implementation. xilinx entries with `/` are series7 / ultrascale_plus.
Library prefixes (`sg13g2_`, `sg13cmos5l_`) are omitted. Interfaces (`ClockOut_ifc`, `ResetOut_ifc`, `ClockGate_ifc`,
`ClockMux2_ifc`, `Sync2_ifc`, `IOBuf_ifc`, `Oddr_ifc`, `Iddr_ifc`, `DiffOut_ifc`) are in `CellIfc`;
`sram_1p`/`sram_2p` use `BRAM_PORT`/`BRAM_DUAL_PORT` from `BRAMCore`, re-exported by `TechCells`.
`buffer` is not named `buf`, which bsc reserves as a Verilog keyword.

| Cell                | Behaviour                                                                                   |
|---------------------|---------------------------------------------------------------------------------------------|
| `rst_sync`          | asserts with `rst`, deasserts 2 edges of the current clock after release                    |
| `oddr`              | `write(rise, fall)` sampled on the rising edge, 0 when not written; `q` has no clock; generic: 1 cycle more latency |
| `iddr`              | `rise`/`fall` sampled on rising and following falling edge, presented after the next rising edge |
| `clk_out`           | forwards `clk` to a pad through the technology's `oddr`                                     |
| `in_buf`, `out_buf`, `io_buf` | ihp/*: one pad cell per bit, 4 mA drivers; pad supply pins unconnected           |
| `sram_1p`, `sram_2p`| 2^aw words, read data 1 cycle after `put`, held until the next `put`, write returns the written data; `sram_2p` both ports in the current clock |

ihp/* SRAM sizes (words x bits), other sizes are a compile error:

| Cell      | Sizes                                                                                              |
|-----------|----------------------------------------------------------------------------------------------------|
| `sram_1p` | 64x64, 256x8, 256x16, 256x32, 256x48, 256x64, 512x8, 512x16, 512x32, 512x64, 1024x8, 1024x16, 1024x32, 1024x64, 2048x64, 4096x8, 4096x16, 8192x32 |
| `sram_2p` | 64x32, 256x8, 256x16, 256x32, 512x8, 512x16, 512x32, 1024x16, 1024x32                              |

Macro list from IHP-Open-PDK `sg13g2_sram` (generated August 2025), which `sg13cmos5l_sram` links to;
`*_DLY` tied to 1, bit mask all ones, BIST disabled. sg13cmos5l is only on the IHP-Open-PDK `dev`
branch; port stubs taken from `f658ac2`.

## Extending

| Addition       | Files                                                                                             |
|----------------|---------------------------------------------------------------------------------------------------|
| single-folder tech | `<tech>/TechInfo.bsv`, `<tech>/<cell>.bsv` per overridden cell                                |
| FPGA vendor    | `<vendor>/<cell>.bsv`, `<vendor>/primitives/`                                                     |
| FPGA family    | `<vendor>/<family>/TechInfo.bsv`, `<vendor>/<family>/primitives/Blue<Vendor>.bsv`, family overrides |
| cell           | `generic/<cell>.bsv`, interface in `common/CellIfc.bsv`, import/export in `common/TechCells.bsv`, instance in `test/tech_test_top.bsv` |

`TechInfo.bsv` contains `String tech_name = "<TECH>";`.

## Testing

```sh
make sim                         # bluesim testbench, generic
make check TECH=xilinx/series7   # Verilog elaboration + yosys hierarchy/port check
make check_all                   # check for every TECH
```

| Requirement | |
|-------------|-|
| `BSV_TOOLS` | path to BSVTools, from `.bsv_tools` or the command line |
| yosys       | for `check`; Xilinx/ECP5 use yosys' bundled cell libraries, ASIC techs `test/cells/<TECH, / as _>.v` |

Bluesim does not simulate imported Verilog cells: non-generic techs and the generic `oddr`, `iddr`
and `clk_out` are checked in Verilog only. `<tech>/rtl/` folders are on the Verilog and yosys
library path.
