# BlueTech

Technology cell library for Bluespec, built for [BSVTools](https://github.com/timksf/BSVTools) projects.
Portable cells with one implementation per technology, and vendor primitives per family. TECH selects the
implementation.

![Technology cells around portable Bluespec logic](docs/block-diagram.drawio.svg)

## Layout

```
bluetech/
├── *.mk                      makefile includes for BSVTools projects
├── hdl/
│   ├── src/
│   │   ├── common/           TechCells, cell interfaces, clock and reset helpers
│   │   ├── generic/          behavioral implementation of every cell
│   │   └── <vendor>/
│   │       ├── primitives/   vendor primitives
│   │       ├── rtl/          Verilog for the vendor cells
│   │       └── <family>/     family overrides, primitives/ and rtl/
│   └── test/                 test tops, testbench, ASIC cell port stubs
├── script/                   RTL preparation for yosys
└── nix/                      development shell flake
```

## Usage

A project makefile sets TECH and includes BlueTech.mk, for example `TECH := xilinx/series7` followed by
`include path/to/bluetech/BlueTech.mk`.

| TECH                   | Type                | Defines                                  |
|------------------------|---------------------|------------------------------------------|
| generic                | behavioral, default | TECH_GENERIC                             |
| xilinx/series7         | FPGA                | TECH_XILINX_SERIES7, TECH_XILINX         |
| xilinx/ultrascale_plus | FPGA                | TECH_XILINX_ULTRASCALE_PLUS, TECH_XILINX |
| lattice/ecp5           | FPGA                | TECH_LATTICE_ECP5, TECH_LATTICE          |
| ihp/sg13g2             | ASIC                | TECH_IHP_SG13G2, TECH_IHP                |
| ihp/sg13cmos5l         | ASIC                | TECH_IHP_SG13CMOS5L, TECH_IHP            |
| icsprout/ics55v2       | ASIC                | TECH_ICSPROUT_ICS55V2, TECH_ICSPROUT     |

- Valid TECH values are the folders below hdl/src that contain TechInfo.bsv, and TechInfo::tech_name holds the TECH string
- The bsc search path runs from the most specific TECH level down to generic and common, and a package comes from the
  first folder that contains it
- A TECH change within one BUILDDIR marks all .bo files in it outdated

| Package       | Exports                                                      |
|---------------|--------------------------------------------------------------|
| TechCells     | cell modules, CellIfc, TechInfo                              |
| BlueXilinx    | primitives of the selected Xilinx family, clock helpers      |
| BlueLattice   | primitives of the selected Lattice family, clock helpers     |
| ClockWires    | conversions between pins and clocked logic                   |
| ASIC packages | pad primitives, imported one by one                          |

## Cells

| Module                                          | generic                  | xilinx              | lattice/ecp5 | ihp/sg13g2      | ihp/sg13cmos5l  | icsprout/ics55v2    |
|-------------------------------------------------|--------------------------|---------------------|--------------|-----------------|-----------------|---------------------|
| buffer(Bit#(n))                                 | wire                     |                     |              | buf_1           | buf_1           | BUFX1               |
| flop(reset_val), async reset                    | mkRegA                   |                     |              |                 |                 | DFFRNQX1 / DFFSNQX1 |
| sync2_from_cc(d_clk), sync2_to_cc(s_clk, s_rst) | SyncBit per bit          | ASYNC_REG flops     |              |                 |                 | DFFRNQX1 cells      |
| rst_sync(rst)                                   | mkAsyncReset, 2 stages   | ASYNC_REG flops     |              |                 |                 | 2 DFFRNQX1          |
| clk_buf(clk)                                    | pass through             | BUFG                | DCCA         |                 |                 | CLKBUFX2            |
| clk_inv(clk)                                    | ClockInverter            |                     |              | inv_1           | inv_1           | CLKINVX1            |
| clk_gate                                        | GatedClock               | BUFGCE              | DCCA         | lgcp_1          | lgcp_1          | CKGTX1              |
| clk_mux2(clk0, clk1)                            | ClockMux                 | BUFGMUX             |              | mux2_1          | mux2_1          | CLKMX2X1            |
| clk_diff_in(clk_p, clk_n)                       | positive leg             | IBUFDS              | ILVDS        |                 |                 |                     |
| clk_out(clk)                                    | oddr with rise 1, fall 0 |                     |              |                 |                 |                     |
| oddr                                            | oddr_generic.v           | ODDR / ODDRE1       | ODDRX1F      |                 |                 | DFF(N)QX1, CLKMX2X1 |
| oserdes(clk_fast), DDR serializer               | oddr with a gearbox      | OSERDESE2 / gearbox |              |                 |                 |                     |
| iddr(d)                                         | iddr_generic.v           | IDDR / IDDRE1       | IDDRX1F      |                 |                 | DFF(N)QX1           |
| in_buf(Bit#(n))                                 | wire                     | IBUF                |              | IOPadIn         | IOPadIn         | PDISDU              |
| in_pad(pad_clk), pad as a method                | in_buf                   |                     |              |                 |                 |                     |
| out_buf(Bit#(n))                                | wire                     | OBUF                |              | IOPadOut4mA     | IOPadOut4mA     | PDBSDU              |
| io_buf                                          | TriState                 | IOBUF               | BB           | IOPadInOut4mA   | IOPadInOut4mA   | PDBSDU              |
| out_buf_drive(drive, Bit#(n))                   | out_buf                  | out_buf             | out_buf      | IOPadOut*mA     | IOPadOut*mA     | PDBSDU              |
| io_buf_drive(drive)                             | io_buf                   | io_buf              | io_buf       | IOPadInOut*mA   | IOPadInOut*mA   | PDBSDU              |
| diff_in(Bit#(n) p, Bit#(n) n)                   | positive leg             | IBUFDS              | ILVDS        |                 |                 |                     |
| diff_out(Bit#(n))                               | d, ~d                    | OBUFDS              | OLVDS        |                 |                 |                     |
| sram_1p                                         | mkBRAMCore1              |                     |              | RM_IHPSG13_1P_* | RM_IHPSG13_1P_* | error               |
| sram_2p                                         | mkBRAMCore2              |                     |              | RM_IHPSG13_2P_* | RM_IHPSG13_2P_* | error               |
| regfile                                         | mkRegFileFull            |                     |              | dlhq_1 latches  | dlhq_1 latches  |                     |
<!--
- Empty entries use the generic implementation
- xilinx `A / B` is series7 / ultrascale_plus
- Library prefixes `sg13g2_` and `sg13cmos5l_` and the icsprout Vt suffix `_9TSVT` are omitted
- Pad drivers default to 4 mA on ihp and drive code 4 of 0-7 on icsprout. Pad supply pins are left unconnected
- `io_buf_drive` and `out_buf_drive` take a portable `PadDrive_t` (`PAD_DRIVE_LOW`, `MID`, `HIGH`), which is 4/16/30 mA on ihp
  and drive code 0/3/7 (relative strength 1/4/9) on icsprout. FPGA and generic
  builds use their `io_buf`/`out_buf`. LOW is for static and slow pins, MID for fast signals, HIGH for heavy loads
- Interfaces are in `CellIfc`, `sram_1p`/`sram_2p` use `BRAM_PORT`/`BRAM_DUAL_PORT` from `BRAMCore`
- `regfile` is a `RegFile#(Bit#(aw), Bit#(dw))` for memories below an SRAM macro, on ihp a latch array with a clock
  gate (`lgcp_1`) per word (regfile_latch_ihp.v in the rtl folder of each process), elsewhere `mkRegFileFull`
- `clk_gate` registers its enable, `set_gate` in cycle n stops or restarts the edges from the end of cycle n + 1. Every
  technology passes the registered enable to bsc as the gate of the output clock (`clock_add_gate` in `ClockWires`), so
  rules that use state in the gated domain do not fire while it is off, as with the generic GatedClock
- Timing and port behavior of each cell are documented in `CellIfc.bsv` and the generic implementation
- Cells use default settings. Pads and differential buffers with other settings (drive strength,
  pulls, Schmitt input, open drain, `DIFF_TERM`, `IOSTANDARD`) come from the tech primitives
  `iopad` (ihp), `pdbsdu` (icsprout) and `ibufds`/`obufds`/`iobuf` (xilinx)
- `buffer` is not named `buf`, which bsc reserves as a Verilog keyword -->

### ICsprout 55 nm

- ics55v2 uses the 9 track ICsprout55_SC9T_BASIC cells and the IC055L_GPIO3P3V_CDG pads at 2.5 V from the
  [icsprout55-pdk](https://github.com/openecos-projects/icsprout55-pdk)
- SVT is the default threshold voltage, `-D ICS55_HVT` or `-D ICS55_LVT` switches every icsprout cell to HVT or LVT
- Flops use the active low bsc default reset. The synchronizer flops are named cell instances, so CDC constraints can
  find them and synthesis keeps them
- Pad primitives cover digital, oscillator and analog pads. The pad ring flow places supply, corner, cut and filler pads
- There are no SRAM macros, so sram_1p and sram_2p are elaboration errors and regfile covers small memories

## Extending

| Addition      | Changes                                                                          |
|---------------|----------------------------------------------------------------------------------|
| technology    | a folder with TechInfo.bsv and one file per overridden cell                      |
| vendor        | cells and primitives shared by all families in the vendor folder                 |
| family        | a family folder below the vendor, with a primitive package like BlueXilinx       |
| cell          | generic implementation, interface in CellIfc, export in TechCells, test instance |
| ASIC cell map | port stubs in hdl/test/cells for the yosys check                                 |
| primitives    | instances in the vendor test top in hdl/test                                     |

## Testing

| Command                          | Check                                                    |
|----------------------------------|----------------------------------------------------------|
| `make sim`                       | Bluesim testbench of the generic cells                   |
| `make check TECH=xilinx/series7` | Verilog elaboration, yosys hierarchy and port check      |
| `make check_all`                 | check for every TECH                                     |

- `nix develop ./nix` or direnv provides make, bsc, the Bluesim C++ toolchain, Python 3 and yosys
- BSV_TOOLS points to BSVTools, from .bsv_tools or the command line
- Xilinx and ECP5 checks use the cell libraries bundled with yosys, ASIC checks the port stubs in hdl/test/cells
- Bluesim does not simulate imported Verilog cells, so non-generic techs and the generic DDR cells are checked in
  Verilog only

## Example project

[Capture and replay](examples/capture-replay/) is a downstream BSVTools project with a shared tri-state data bus,
command and status pads and two 256-byte SRAM banks. It covers Vivado synthesis for Artix-7 and routed LibreLane
layouts for IHP SG13G2 and SG13CMOS5L. It demonstrates how a single Bluespec top module can be compiled to different technologies.

| Artix-7 placement | SG13G2 routed layout | SG13CMOS5L routed layout |
|---|---|---|
| [![Artix-7 placement showing the I/O bank, logic, and block RAM](examples/capture-replay/docs/artix7-placement.png)](examples/capture-replay/docs/artix7-placement.png) | [![Routed SG13G2 layout](examples/capture-replay/docs/sg13g2.png)](examples/capture-replay/docs/sg13g2.png) | [![Routed SG13CMOS5L layout](examples/capture-replay/docs/sg13cmos5l.png)](examples/capture-replay/docs/sg13cmos5l.png) |

## License

MIT, see [LICENSE](LICENSE).
