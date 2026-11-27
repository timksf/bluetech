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
hdl/src/icsprout/                            cells of both ICsprout 55 nm families, sram_1p (ics55_ecos_sram macros)
hdl/src/icsprout/rtl/                        sram_1p_icsprout.v macro selection
hdl/src/icsprout/sram/                       SRAM macro manifest, fetch.sh; the macros themselves are not in git
hdl/src/icsprout/ics55v1/                    TechInfo, pad cells (ics55_LLSC_H7C cells, P65_1233 3.3 V pads)
hdl/src/icsprout/ics55v1/primitives/         ics55_stdcell (H7C cells), pbmux (PBMUX pad), p65_1233 (oscillator, analog pads)
hdl/src/icsprout/ics55v2/                    TechInfo, clk_buf, pad cells (ICsprout55_SC9T cells, IC055L 2.5 V pads)
hdl/src/icsprout/ics55v2/primitives/         ics55_stdcell (SC9T cells), pdbsdu (PDBSDU/PDISDU pads), ic055l (oscillators, analog pads)
hdl/test/                                    tech_test_top, testbench, <vendor>_test_top, cells/<TECH, / as _>.v port stubs
script/                                      prepare_rtl.py (inout alias expansion for yosys), gen_icsprout_sram.py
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
| `icsprout/ics55v2`       | ASIC                    |

Valid TECH values are the folders containing `TechInfo.bsv`.

bsc search path below `hdl/src/`, in order (example `TECH=xilinx/series7`):

```
xilinx/series7  xilinx/series7/primitives  xilinx  xilinx/primitives  generic  common
```

A package is taken from the first folder that contains it.

Defines: `-D TECH_<LEVEL>` per TECH level, `/` replaced by `_`, upper case
(`TECH_XILINX_SERIES7`, `TECH_XILINX`; `TECH_IHP_SG13G2`; `TECH_ICSPROUT_ICS55V2`, `TECH_ICSPROUT`).

`TechInfo::tech_name` is the TECH string.

On a TECH change within one `BUILDDIR`, all `.bo` files in it are marked outdated.

```bsv
import TechCells :: *;     // cells, CellIfc, TechInfo
import BlueXilinx :: *;    // primitives of the selected Xilinx family, ClockWires, DiffClockAdapter
import BlueLattice :: *;   // primitives of the selected Lattice family, ClockWires, DiffClockAdapter
```

`TechCells` exports the cell modules only; `*_raw` wrappers are not exported. `BlueXilinx` and
`BlueLattice` exist once per family and export only that family's primitives. ASIC primitives are
imported by package (`import iopad :: *;`, `import pbmux :: *;`, `import pdbsdu :: *;`).

`ClockWires` provides `mkClockFromBit`, `reset_wire`, and `mkPinValue` for
connecting physical pins to clocked logic. Its Verilog adapters are in the
common RTL directory added by `BlueTech.mk`.

## Cells

| Module                                              | generic                    | xilinx            | lattice/ecp5 | ihp/sg13g2        | ihp/sg13cmos5l    | icsprout/ics55v1      | icsprout/ics55v2        |
|-----------------------------------------------------|----------------------------|-------------------|--------------|-------------------|-------------------|-----------------------|-------------------------|
| `buffer(Bit#(n))`                                   | wire                       |                   |              | `buf_1`           | `buf_1`           | `BUFX1`               | `BUFX1`                 |
| `flop(reset_val)`, async reset                      | `mkRegA`                   |                   |              |                   |                   | `DFFRQX1` / `DFFSQX1` | `DFFRNQX1` / `DFFSNQX1` |
| `sync2_from_cc(d_clk)`, `sync2_to_cc(s_clk, s_rst)` | `SyncBit` per bit          | `ASYNC_REG` flops |              |                   |                   | `DFFRQX1` cells       | `DFFRNQX1` cells        |
| `rst_sync(rst)`                                     | `mkAsyncReset`, 2 stages   | `ASYNC_REG` flops |              |                   |                   | 2 `DFFRQX1`           | 2 `DFFRNQX1`            |
| `clk_buf(clk)`                                      | pass through               | `BUFG`            | `DCCA`       |                   |                   |                       | `CLKBUFX2`              |
| `clk_inv(clk)`                                      | `ClockInverter`            |                   |              | `inv_1`           | `inv_1`           | `INVX1`               | `CLKINVX1`              |
| `clk_gate`                                          | `GatedClock`               | `BUFGCE`          | `DCCA`       | `lgcp_1`          | `lgcp_1`          | `ICGX1`               | `CKGTX1`                |
| `clk_mux2(clk0, clk1)`                              | `ClockMux`                 | `BUFGMUX`         |              | `mux2_1`          | `mux2_1`          | `MUX2X1`              | `CLKMX2X1`              |
| `clk_diff_in(clk_p, clk_n)`                         | positive leg               | `IBUFDS`          | `ILVDS`      |                   |                   |                       |                         |
| `clk_out(clk)`                                      | `oddr` with rise 1, fall 0 |                   |              |                   |                   |                       |                         |
| `oddr`                                              | `oddr_generic.v`           | `ODDR` / `ODDRE1` | `ODDRX1F`    |                   |                   | `DFF(N)QX1`, `MUX2X1` | `DFF(N)QX1`, `CLKMX2X1` |
| `iddr(d)`                                           | `iddr_generic.v`           | `IDDR` / `IDDRE1` | `IDDRX1F`    |                   |                   | `DFF(N)QX1`           | `DFF(N)QX1`             |
| `in_buf(Bit#(n))`                                   | wire                       | `IBUF`            |              | `IOPadIn`         | `IOPadIn`         | `PBMUX`               | `PDISDU`                |
| `out_buf(Bit#(n))`                                  | wire                       | `OBUF`            |              | `IOPadOut4mA`     | `IOPadOut4mA`     | `PBMUX`               | `PDBSDU`                |
| `io_buf`                                            | `TriState`                 | `IOBUF`           | `BB`         | `IOPadInOut4mA`   | `IOPadInOut4mA`   | `PBMUX`               | `PDBSDU`                |
| `out_buf_drive(drive, Bit#(n))`                     | `out_buf`                  | `out_buf`         | `out_buf`    | `IOPadOut*mA`     | `IOPadOut*mA`     | `PBMUX`               | `PDBSDU`                |
| `io_buf_drive(drive)`                               | `io_buf`                   | `io_buf`          | `io_buf`     | `IOPadInOut*mA`   | `IOPadInOut*mA`   | `PBMUX`               | `PDBSDU`                |
| `diff_in(Bit#(n) p, Bit#(n) n)`                     | positive leg               | `IBUFDS`          | `ILVDS`      |                   |                   |                       |                         |
| `diff_out(Bit#(n))`                                 | `d`, `~d`                  | `OBUFDS`          | `OLVDS`      |                   |                   |                       |                         |
| `sram_1p`                                           | `mkBRAMCore1`              |                   |              | `RM_IHPSG13_1P_*` | `RM_IHPSG13_1P_*` | `ics55_ecos_sram_*`   | `ics55_ecos_sram_*`     |
| `sram_2p`                                           | `mkBRAMCore2`              |                   |              | `RM_IHPSG13_2P_*` | `RM_IHPSG13_2P_*` | error                 | error                   |
<!-- 
- Empty entries use the generic implementation.
- xilinx `A / B`: series7 / ultrascale_plus.
- Library prefixes `sg13g2_`, `sg13cmos5l_` and `P65_1233_` and the icsprout Vt suffixes (`H7R`, `_9TSVT`) are omitted.
- Pad drivers: 4 mA on ihp, 8 mA on icsprout/ics55v1, drive code 4 of 0-7 on icsprout/ics55v2; pad supply pins are left unconnected.
- `io_buf_drive`/`out_buf_drive` take a portable `PadDrive_t` (`PAD_DRIVE_LOW`, `MID`, `HIGH`): 4/16/30 mA on ihp,
  2/8/16 mA on icsprout/ics55v1, drive code 0/3/7 (relative strength 1/4/9) on icsprout/ics55v2; FPGA and generic
  builds use their `io_buf`/`out_buf`. LOW is for static and slow pins, MID for fast signals, HIGH for heavy loads.
- Interfaces are in `CellIfc`; `sram_1p`/`sram_2p` use `BRAM_PORT`/`BRAM_DUAL_PORT` from `BRAMCore`.
- Timing and port behaviour of each cell are documented in `CellIfc.bsv` and the generic implementation.
- Cells use default settings. Pads and differential buffers with other settings (drive strength,
  pulls, Schmitt input, open drain, `DIFF_TERM`, `IOSTANDARD`) come from the tech primitives:
  `iopad` (ihp), `pbmux` (icsprout/ics55v1), `pdbsdu` (icsprout/ics55v2), `ibufds`/`obufds`/`iobuf` (xilinx).
- `buffer` is not named `buf`, which bsc reserves as a Verilog keyword. -->

### ICsprout 55 nm

- Two families of the [icsprout55-pdk](https://github.com/openecos-projects/icsprout55-pdk): `ics55v1`
  (branch `ics55-v1`, 7 track `ics55_LLSC_H7C*`, `ICsprout_55LLULP1233_IO` pads at 3.3 V) and `ics55v2`
  (`main`, 9 track `ICsprout55_SC9T_BASIC_*`, `IC055L_GPIO3P3V_CDG` pads at 2.5 V, the voltage the
  shuttles take). The cells in `icsprout/` are shared and instantiate the family's `ics55_stdcell` wrappers.
- Threshold voltage: RVT (`H7CR`) / SVT (`9TSVT`) by default, `-D ICS55_HVT` or `-D ICS55_LVT` in the
  bsc flags switches every icsprout cell to the HVT or LVT library.
- Flops reset with the active low bsc default reset. The synchronizer flop instance names end in
  `i_meta_<bit>`/`i_sync_<bit>` (sync2) and `i_meta`/`i_sync` (rst_sync) for CDC constraints; they are
  cell instances, so synthesis keeps them.
- Pad primitives: `pbmux_in/out/triout`, `pbmux` and `p65_pwe`, `p65_par`, `p65_par_5` (ics55v1);
  `pdisdu`, `pdbsdu_in/out/triout`, `pdbsdu`, `poscx`, `poscxfr`, `pana2`, `pana2i`, `pana2c` (ics55v2).
  Supply, corner, cut and filler pads are placed by the pad ring flow, the primitive packages list them.
- `sram_1p` uses compiler macros, the same for both families, see [hdl/src/icsprout/sram](hdl/src/icsprout/sram/).
  There are no dual port macros and two single port macros cannot emulate one, so `sram_2p` is an
  elaboration error.

## Extending

Paths are relative to `hdl/src/`, except `hdl/test/`.

| Addition      | Files                                                                                                    |
|---------------|----------------------------------------------------------------------------------------------------------|
| single tech   | `<tech>/TechInfo.bsv`, `<tech>/<cell>.bsv` per overridden cell                                           |
| vendor        | `<vendor>/<cell>.bsv` and `<vendor>/primitives/` shared by all families                                  |
| family        | `<vendor>/<family>/TechInfo.bsv`, family overrides, `<vendor>/<family>/primitives/Blue<Vendor>.bsv`      |
| cell          | `generic/<cell>.bsv`, interface in `common/CellIfc.bsv`, import/export in `common/TechCells.bsv`, instance in `hdl/test/tech_test_top.bsv` |
| ASIC cell map | port stubs in `hdl/test/cells/<TECH, / as _>.v`, vendor wide ones in `hdl/test/cells/<vendor>.v`         |
| primitives    | instances in `hdl/test/<vendor>_test_top.bsv`, elaborated by `make check` next to `tech_test_top`        |

`TechInfo.bsv` contains `String tech_name = "<TECH>";`.

## Testing

```sh
make sim                         # bluesim testbench, generic
make check TECH=xilinx/series7   # Verilog elaboration + yosys hierarchy/port check
make check_all                   # check for every TECH
```

- `BSV_TOOLS` points to BSVTools, from `.bsv_tools` or the command line.
- `check` needs yosys. Xilinx and ECP5 use yosys' bundled cell libraries, ASIC techs the port stubs
  in `hdl/test/cells/`. For icsprout the stubs are extracted from the PDK cell and pad Verilog and the
  compiler's macro stubs.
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
