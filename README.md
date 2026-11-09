# BlueTech

Technology cell library for Bluespec. Portable cells with per-technology implementations, and
vendor primitives per FPGA family.

## Layout

```
BlueTech.mk                          makefile include for BSVTools projects
BlueXilinx.mk                        BlueTech.mk with TECH ?= xilinx/series7
common/                              TechCells, CellIfc, ClockWires, DiffClockAdapter, rtl/
generic/                             behavioural implementation of every cell, TechInfo
xilinx/                              cells for all Xilinx families
xilinx/primitives/                   bufg, bufgce, ibufds, iobuf, bscane2, jtag_sime2, glbl
xilinx/series7/                      TechInfo
xilinx/series7/primitives/           BlueXilinx, plle2_adv, idelaye2
xilinx/ultrascale_plus/              TechInfo
xilinx/ultrascale_plus/primitives/   BlueXilinx, mmcme4_adv
lattice/ecp5/                        TechInfo, cells
lattice/ecp5/primitives/             BlueLattice, dcca, bb, ilvds, delayf, ehxplll, jtagg
ihp_sg13g2/                          TechInfo, cells (sg13g2_stdcell)
ihp_sg13cmos5l/                      TechInfo, cells (sg13cmos5l_stdcell)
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
| `ihp_sg13g2`             | ASIC                    |
| `ihp_sg13cmos5l`         | ASIC                    |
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

| Module                                             | generic           | xilinx    | lattice/ecp5 | ihp_*    | icsprout55  |
|----------------------------------------------------|-------------------|-----------|--------------|----------|-------------|
| `buffer(Bit#(n))`                                  | wire              |           |              | `buf_1`  | `BUFX1H7R`  |
| `flop(reset_val)`, async reset                     | `mkRegA`          |           |              |          |             |
| `sync2_from_cc(d_clk)`, `sync2_to_cc(s_clk, s_rst)`| `SyncBit` per bit |           |              |          |             |
| `clk_buf(clk)`                                     | pass through      | `BUFG`    | `DCCA`       |          |             |
| `clk_inv(clk)`                                     | `ClockInverter`   |           |              | `inv_1`  | `INVX1H7R`  |
| `clk_gate`                                         | `GatedClock`      | `BUFGCE`  | `DCCA`       | `lgcp_1` | `ICGX1H7R`  |
| `clk_mux2(clk0, clk1)`                             | `ClockMux`        | `BUFGMUX` |              | `mux2_1` | `MUX2X1H7R` |
| `clk_diff_in(clk_p, clk_n)`                        | positive leg      | `IBUFDS`  | `ILVDS`      |          |             |
| `io_buf`                                           | `TriState`        | `IOBUF`   | `BB`         |          |             |

Empty entries use the generic implementation. Interfaces (`ClockOut_ifc`, `ClockGate_ifc`,
`ClockMux2_ifc`, `Sync2_ifc`, `IOBuf_ifc`) are in `CellIfc`. `buffer` is not named `buf`, which bsc
reserves as a Verilog keyword.

## Extending

| Addition       | Files                                                                                             |
|----------------|---------------------------------------------------------------------------------------------------|
| ASIC tech      | `<tech>/TechInfo.bsv`, `<tech>/<cell>.bsv` per overridden cell                                    |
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
| yosys       | for `check`; Xilinx/ECP5 use yosys' bundled cell libraries, ASIC techs `test/cells/<tech>.v` |

Bluesim does not simulate imported Verilog cells, so non-generic techs are checked in Verilog only.
