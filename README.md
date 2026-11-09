# Tech cell library for Bluespec

A small set of technology independent cells with one implementation per technology, plus the
native primitives of each technology (PLLs, delays, JTAG, ...) under their vendor names.
Naming tells you what a module puts into the netlist:

- Cells and native primitives are lowercase snake_case without the `mk` prefix, matching the
  Verilog cell names: `clk_gate.bsv` holds `package clk_gate` with `module clk_gate`.
- Everything else follows the usual Bluespec style: CamelCase packages (`CellIfc`, `TechInfo`,
  `DiffClockAdapter`) and `mk` modules.
- Functions are snake_case, including module wrappers such as `wrap_diff_clk`.

```
common/                TechCells, CellIfc, ClockWires, DiffClockAdapter, rtl/
generic/               behavioural version of every cell, the fallback for all technologies
xilinx/                cells mapped to Xilinx primitives
xilinx/native/         BlueXilinx, bufg, bufgce, ibufds, iobuf, idelaye2, plle2_adv, mmcme4_adv, bscane2, jtag_sime2, glbl
lattice/               cells mapped to Lattice ECP5 primitives
lattice/native/        BlueLattice, dcca, bb, ilvds, delayf, ehxplll, jtagg
ihp_sg13g2/            IHP SG13G2 BiCMOS, sg13g2_stdcell
ihp_sg13cmos5l/        IHP SG13CMOS5L CMOS only (5 metals, no HBT), sg13cmos5l_stdcell
icsprout55/            ICsprout 55nm, RVT cells from ics55_LLSC_H7CR
```

## Using it from a BSVTools project

```make
TECH := xilinx                 # optional, defaults to generic; make TECH=lattice also works
include path/to/bluetech/tech.mk
```

`tech.mk` puts `$(TECH)`, `$(TECH)/native`, `generic` and `common` on the bsc search path in that
order. Each cell is its own package with the same name in every folder, so a cell missing in
`$(TECH)` is taken from `generic`. Projects that include `BlueXilinx.mk` get `TECH=xilinx`.

```bsv
import TechCells :: *;      // every portable cell, CellIfc and TechInfo
import BlueXilinx :: *;     // Xilinx native primitives, ClockWires and DiffClockAdapter
import BlueLattice :: *;    // the same for Lattice ECP5
```

`TechCells` imports each cell by package name, so the fallback to `generic` applies to each cell
separately. It exports only the cell modules, not the technology specific `*_raw` wrappers, so code
that compiles against it stays portable. The vendor bundles only exist for their TECH.

`-D TECH_<NAME>` (for example `TECH_IHP_SG13G2`) is defined for the compile, and
`TechInfo::tech_name` holds the name as a `String`. When TECH changes inside one build folder,
the compiled packages there are marked outdated so bsc recompiles them.

## Cells

| Package         | Module                                        | generic           | xilinx    | lattice | ihp_*      | icsprout55  |
|-----------------|-----------------------------------------------|-------------------|-----------|---------|------------|-------------|
| `buffer`        | `buffer(Bit#(n))`                             | wire              |           |         | `buf_1`    | `BUFX1H7R`  |
| `flop`          | `flop(reset_val)`, async reset                | `mkRegA`          |           |         |            |             |
| `sync2`         | `sync2_from_cc(d_clk)`, `sync2_to_cc(s_clk, s_rst)` | `SyncBit` per bit |   |         |            |             |
| `clk_buf`       | `clk_buf(clk)`                                | pass through      | `BUFG`    | `DCCA`  |            |             |
| `clk_inv`       | `clk_inv(clk)`                                | `ClockInverter`   |           |         | `inv_1`    | `INVX1H7R`  |
| `clk_gate`      | `clk_gate`                                    | `GatedClock`      | `BUFGCE`  | `DCCA`  | `lgcp_1`   | `ICGX1H7R`  |
| `clk_mux2`      | `clk_mux2(clk0, clk1)`                        | `ClockMux`        | `BUFGMUX` |         | `mux2_1`   | `MUX2X1H7R` |
| `clk_diff_in`   | `clk_diff_in(clk_p, clk_n)`                   | positive leg      | `IBUFDS`  | `ILVDS` |            |             |
| `io_buf`        | `io_buf`                                      | `TriState`        | `IOBUF`   | `BB`    |            |             |

Empty entries use the generic version. Interfaces (`ClockGate_ifc`, `ClockMux2_ifc`, `Sync2_ifc`,
`IOBuf_ifc`) are in `CellIfc`; import it alongside the cell, or use `TechCells`. The buffer is called `buffer`
because bsc reserves Verilog keywords such as `buf`.

Native primitives keep their full interface. Their modules are named after the primitive
(`plle2_adv`, `ehxplll`, `idelaye2_fixed`), the BVI wrappers end in `_raw`, and config helpers in
`_cfg`. They only exist in `<tech>/native/`, so using one with another TECH fails with a missing
package. Keep those in a thin per-target top that hands clocks to the portable design.

## Adding a technology or cell

- New technology: create `<tech>/TechInfo.bsv` with `String tech_name = "<tech>";`, then add
  only the cells that map to real primitives. Native primitives go into `<tech>/native/`.
- New cell: add its interface to `common/CellIfc.bsv` (if any), a behavioural `generic/<cell>.bsv`,
  an import and export in `common/TechCells.bsv`, and an instance in `test/tech_test_top.bsv`.

## Testing

```sh
make sim                       # bluesim checks of the generic cells
make check TECH=xilinx         # elaborate tech_test_top to Verilog, yosys hierarchy/port check
make check_all                 # every technology
```

`BSV_TOOLS` must point at BSVTools (`.bsv_tools` or the command line). `check` needs yosys;
xilinx and lattice use yosys' bundled cell libraries, the ASIC technologies use the port stubs in
`test/cells/<tech>.v`, copied from the PDK Verilog. Bluesim cannot simulate imported Verilog cells,
so technologies other than generic are only checked in Verilog.
