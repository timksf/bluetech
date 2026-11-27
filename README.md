# BlueTech

Technology cell library for Bluespec. Portable cells with per-technology implementations, and
vendor primitives per FPGA family.

Typical integration points for the technology cells are shown below. The clock mux can select
an independent clock for domain B; `sync2` carries a single-bit control between the domains.
Cell implementations are selected by `TECH`; device-specific details are in the vendor documentation.

![Technology cells around portable Bluespec logic](docs/block-diagram.drawio.svg)

## Layout

```
BlueTech.mk                                  makefile include for BSVTools projects
BlueXilinx.mk                                BlueTech.mk with TECH ?= xilinx/series7
BlueLattice.mk                               BlueTech.mk with TECH ?= lattice/ecp5
hdl/src/common/                              TechCells, CellIfc, ClockWires, DiffClockAdapter
hdl/src/common/rtl/                          Verilog for generic oddr/iddr and the clock/reset wires
hdl/src/generic/                             behavioural implementation of every cell, TechInfo
hdl/src/xilinx/                              cells for all Xilinx families
hdl/src/xilinx/rtl/                          sync2_async_reg.v, rst_sync_async_reg.v
hdl/src/xilinx/primitives/                   bufg, bufgce, ibuf, obuf, ibufds, obufds, iobuf, bscane2, jtag_sime2, glbl
hdl/src/xilinx/series7/                      TechInfo
hdl/src/xilinx/series7/primitives/           BlueXilinx, plle2_adv, idelaye2
hdl/src/xilinx/ultrascale_plus/              TechInfo
hdl/src/xilinx/ultrascale_plus/primitives/   BlueXilinx, mmcme4_adv
hdl/src/lattice/ecp5/                        TechInfo, cells
hdl/src/lattice/ecp5/primitives/             BlueLattice, dcca, bb, ilvds, delayf, ehxplll, jtagg
hdl/src/ihp/                                 sram_1p, sram_2p for both IHP processes (sg13g2_sram macros)
hdl/src/ihp/rtl/                             sram_1p_ihp.v, sram_2p_ihp.v macro selection
hdl/src/ihp/sg13g2/                          TechInfo, cells (sg13g2_stdcell, sg13g2_io)
hdl/src/ihp/sg13g2/primitives/               iopad: in, out, triout, inout pads, 4/16/30 mA
hdl/src/ihp/sg13cmos5l/                      TechInfo, cells (sg13cmos5l_stdcell, sg13cmos5l_io)
hdl/src/ihp/sg13cmos5l/primitives/           iopad: in, out, triout, inout pads, 4/16/30 mA
hdl/src/icsprout/ics55v1/                    TechInfo, cells (ics55_LLSC_H7CR, RVT)
hdl/src/icsprout/ics55v1/primitives/         pbmux: pad with drive, pull, Schmitt and open drain config
hdl/test/                                    tech_test_top, testbench, cells/<TECH, / as _>.v port stubs
script/                                      prepare_rtl.py, inout alias expansion for yosys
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
| `icsprout/ics55v1`       | ASIC                    |

Valid TECH values are the folders containing `TechInfo.bsv`.

bsc search path below `hdl/src/`, in order (example `TECH=xilinx/series7`):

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
`BlueLattice` exist once per family and export only that family's primitives. ASIC primitives are
imported by package (`import iopad :: *;`, `import pbmux :: *;`).

`ClockWires` provides `mkClockFromBit`, `reset_wire`, and `mkPinValue` for
connecting physical pins to clocked logic. Its Verilog adapters are in the
common RTL directory added by `BlueTech.mk`.

## Cells

| Module                                              | generic                    | xilinx            | lattice/ecp5 | ihp/sg13g2        | ihp/sg13cmos5l    | icsprout/ics55v1 |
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
| `in_buf(Bit#(n))`                                   | wire                       | `IBUF`            |              | `IOPadIn`         | `IOPadIn`         | `PBMUX`     |
| `out_buf(Bit#(n))`                                  | wire                       | `OBUF`            |              | `IOPadOut4mA`     | `IOPadOut4mA`     | `PBMUX`     |
| `io_buf`                                            | `TriState`                 | `IOBUF`           | `BB`         | `IOPadInOut4mA`   | `IOPadInOut4mA`   | `PBMUX`     |
| `diff_in(Bit#(n) p, Bit#(n) n)`                     | positive leg               | `IBUFDS`          | `ILVDS`      |                   |                   |             |
| `diff_out(Bit#(n))`                                 | `d`, `~d`                  | `OBUFDS`          | `OLVDS`      |                   |                   |             |
| `sram_1p`                                           | `mkBRAMCore1`              |                   |              | `RM_IHPSG13_1P_*` | `RM_IHPSG13_1P_*` |             |
| `sram_2p`                                           | `mkBRAMCore2`              |                   |              | `RM_IHPSG13_2P_*` | `RM_IHPSG13_2P_*` |             |
<!-- 
- Empty entries use the generic implementation.
- xilinx `A / B`: series7 / ultrascale_plus.
- Library prefixes `sg13g2_`, `sg13cmos5l_` and `P65_1233_` are omitted.
- Pad drivers: 4 mA on ihp, 8 mA on icsprout/ics55v1; pad supply pins are left unconnected.
- Interfaces are in `CellIfc`; `sram_1p`/`sram_2p` use `BRAM_PORT`/`BRAM_DUAL_PORT` from `BRAMCore`.
- Timing and port behaviour of each cell are documented in `CellIfc.bsv` and the generic implementation.
- Cells use default settings. Pads and differential buffers with other settings (drive strength,
  pulls, Schmitt input, open drain, `DIFF_TERM`, `IOSTANDARD`) come from the tech primitives:
  `iopad` (ihp), `pbmux` (icsprout/ics55v1), `ibufds`/`obufds`/`iobuf` (xilinx).
- `buffer` is not named `buf`, which bsc reserves as a Verilog keyword. -->

## Extending

Paths are relative to `hdl/src/`, except `hdl/test/`.

| Addition      | Files                                                                                                    |
|---------------|----------------------------------------------------------------------------------------------------------|
| single tech   | `<tech>/TechInfo.bsv`, `<tech>/<cell>.bsv` per overridden cell                                           |
| vendor        | `<vendor>/<cell>.bsv` and `<vendor>/primitives/` shared by all families                                  |
| family        | `<vendor>/<family>/TechInfo.bsv`, family overrides, `<vendor>/<family>/primitives/Blue<Vendor>.bsv`      |
| cell          | `generic/<cell>.bsv`, interface in `common/CellIfc.bsv`, import/export in `common/TechCells.bsv`, instance in `hdl/test/tech_test_top.bsv` |
| ASIC cell map | port stubs in `hdl/test/cells/<TECH, / as _>.v`                                                          |

`TechInfo.bsv` contains `String tech_name = "<TECH>";`.

## Testing

```sh
make sim                         # bluesim testbench, generic
make check TECH=xilinx/series7   # Verilog elaboration + yosys hierarchy/port check
make check_all                   # check for every TECH
```

- `BSV_TOOLS` points to BSVTools, from `.bsv_tools` or the command line.
- `check` needs yosys. Xilinx and ECP5 use yosys' bundled cell libraries, ASIC techs the port stubs
  in `hdl/test/cells/`.
- The `rtl/` folders of all TECH levels are on the Verilog and yosys library path.
- Bluesim does not simulate imported Verilog cells: non-generic techs and the generic `oddr`, `iddr`
  and `clk_out` are checked in Verilog only.

## Example project

[Capture and replay](examples/capture-replay/) shows how a downstream BSVTools
project imports BlueTech for a shared tri-state data bus, command and status pads,
and two 256-byte SRAM banks. It includes Vivado synthesis for Artix-7 and routed
LibreLane layouts for IHP SG13G2 and SG13CMOS5L.

| Artix-7 placement | SG13G2 routed layout | SG13CMOS5L routed layout |
|---|---|---|
| [![Artix-7 placement showing the I/O bank, logic, and block RAM](examples/capture-replay/docs/artix7-placement.png)](examples/capture-replay/docs/artix7-placement.png) | [![Routed SG13G2 layout](examples/capture-replay/docs/sg13g2.png)](examples/capture-replay/docs/sg13g2.png) | [![Routed SG13CMOS5L layout](examples/capture-replay/docs/sg13cmos5l.png)](examples/capture-replay/docs/sg13cmos5l.png) |
