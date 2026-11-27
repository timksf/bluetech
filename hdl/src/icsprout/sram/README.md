# ICsprout SRAM macros

`sram_1p` on `icsprout/ics55v1` and `icsprout/ics55v2` instantiates `ics55_ecos_sram` macros from the
[ECOS Factory SRAM compiler](https://factory.openecos.com/ip/sram) (`TMHDSPZ055ABA`) through
`../rtl/sram_1p_icsprout.v`. The compiler builds single port macros for the 55LLULP process (1.2 V core,
M1-M4), independent of the standard cell library, so one set serves both families. The macro license
is "being finalized" by ECOS, so the packages are not in this repository: `manifest.tsv` records each
package (size, LEF/Liberty figures, download URL, sha256) and `fetch.sh` downloads, checks and extracts
them here (git ignores them).

## Settings

All macros were generated on 2026-11-27 with: word write (no bit write mask), threshold "Balanced",
power mode "Standard", no column repair, no power ring (VDD/VSS pins on M4), bus format `A[0]`.
The column mux follows page previews compared for area on a few sizes: 4 up to 512 words, 8 for 1024 and
2048 words (2048x64 does not allow 16), 16 for 4096x16, 32 for 4096x8; 1024x64 with mux 4 would be a
little smaller and squarer (303 x 156 um, 47192 um2). The compiler page does not ask for a PDK version
and needs no account.

## Regenerating

On the compiler page set words, bits/word and column mux as in `manifest.tsv`, leave the other settings
as above and click "Generate package". A size generated before returns at once; a new one often runs
into a 504 gateway timeout first, the compiler keeps working and a second click a minute later returns
the package (one generation at a time server wide, otherwise `compiler_busy`). The page shows the GitHub
release URL and sha256 that go into `manifest.tsv`. New sizes: add a row, run
`python3 script/gen_icsprout_sram.py .` from the repository root (regenerates `rtl/sram_1p_icsprout.v`,
the size list in `sram_1p.bsv` and the stubs in `hdl/test/cells/icsprout.v`), then `fetch.sh`.

## Files for the flow

After `fetch.sh`, per macro `<m>`:

| Use | File |
|---|---|
| placement / routing | `<m>/lef/<m>.lef` (CLASS BLOCK, pins and obstructions M1-M4, VDD/VSS on M4) |
| timing | `<m>/lib/<m>_<corner>.lib`, corners `tt1p2v25cctyp`, `tt1p2v85cctyp`, `ss1p08v{m40,0,125}ccmax`, `ff1p32v{m40,0,125}ccmin` |
| simulation | `<m>/verilog/<m>.v` (behavioural model with timing checks), `<m>_core.v` (plain model) |
| synthesis black box | `<m>/verilog/<m>_stub.v` |
| power intent | `<m>/power/<m>.cpf` |

There is no GDS: the macro layout is merged by the foundry, the open DRC/LVS flows see a black box.
`MARE` is tied low (characterized default timing), `MAR[3:0]` low. In `sram_1p_icsprout.v` `CEB`
and `GWEB` are the inverted `A_MEN`/`A_WEN`; a write returns the written data and the output holds
while `CEB` is high, matching `BRAM_PORT`.

## Macros

clk->Q: Liberty read arc CLK -> Q, worse of rise and fall at 0.05 ns clock slew and 0.02 pF load;
min period: the larger of the read and write `minimum_period` at 0.05 ns. TT = 1.2 V 25 C,
SS = 1.08 V 125 C. URLs and sha256 are in `manifest.tsv`.

| Macro | Words x bits | Mux | W x H (um) | Area (um2) | clk->Q TT / SS (ns) | Min period TT / SS (ns) |
|---|---|---|---|---|---|---|
| `ics55_ecos_sram_64x16_m4_ww` | 64x16 | 4 | 97.2 x 34.5 | 3358 | 0.90 / 1.95 | 1.21 / 2.59 |
| `ics55_ecos_sram_64x64_m4_ww` | 64x64 | 4 | 298.8 x 34.5 | 10320 | 1.00 / 2.16 | 1.29 / 2.75 |
| `ics55_ecos_sram_128x32_m4_ww` | 128x32 | 4 | 164.4 x 42.5 | 6994 | 0.98 / 2.15 | 1.28 / 2.77 |
| `ics55_ecos_sram_256x8_m4_ww` | 256x8 | 4 | 63.6 x 58.5 | 3725 | 1.03 / 2.32 | 1.35 / 2.98 |
| `ics55_ecos_sram_256x16_m4_ww` | 256x16 | 4 | 97.2 x 58.5 | 5691 | 1.05 / 2.36 | 1.37 / 3.00 |
| `ics55_ecos_sram_256x32_m4_ww` | 256x32 | 4 | 164.4 x 58.5 | 9625 | 1.09 / 2.42 | 1.39 / 3.05 |
| `ics55_ecos_sram_256x48_m4_ww` | 256x48 | 4 | 231.6 x 58.5 | 13558 | 1.12 / 2.49 | 1.42 / 3.11 |
| `ics55_ecos_sram_256x64_m4_ww` | 256x64 | 4 | 298.8 x 58.5 | 17492 | 1.16 / 2.56 | 1.45 / 3.18 |
| `ics55_ecos_sram_512x8_m4_ww` | 512x8 | 4 | 63.6 x 90.5 | 5761 | 1.23 / 2.83 | 1.55 / 3.50 |
| `ics55_ecos_sram_512x16_m4_ww` | 512x16 | 4 | 97.2 x 90.5 | 8803 | 1.24 / 2.86 | 1.56 / 3.52 |
| `ics55_ecos_sram_512x32_m4_ww` | 512x32 | 4 | 164.4 x 90.5 | 14887 | 1.28 / 2.93 | 1.59 / 3.57 |
| `ics55_ecos_sram_512x64_m4_ww` | 512x64 | 4 | 298.8 x 90.5 | 27055 | 1.35 / 3.07 | 1.66 / 3.72 |
| `ics55_ecos_sram_1024x8_m8_ww` | 1024x8 | 8 | 97.2 x 83.6 | 8124 | 1.30 / 2.99 | 1.63 / 3.66 |
| `ics55_ecos_sram_1024x16_m8_ww` | 1024x16 | 8 | 164.4 x 83.6 | 13739 | 1.33 / 3.05 | 1.65 / 3.70 |
| `ics55_ecos_sram_1024x32_m8_ww` | 1024x32 | 8 | 298.8 x 83.6 | 24969 | 1.39 / 3.17 | 1.70 / 3.81 |
| `ics55_ecos_sram_1024x64_m8_ww` | 1024x64 | 8 | 567.6 x 83.6 | 47428 | 1.53 / 3.43 | 1.84 / 4.09 |
| `ics55_ecos_sram_2048x32_m8_ww` | 2048x32 | 8 | 303.4 x 148.6 | 45074 | 1.76 / 4.12 | 2.13 / 4.88 |
| `ics55_ecos_sram_2048x64_m8_ww` | 2048x64 | 8 | 572.2 x 148.6 | 85005 | 1.89 / 4.38 | 2.24 / 5.11 |
| `ics55_ecos_sram_4096x8_m32_ww` | 4096x8 | 32 | 298.8 x 83.6 | 24969 | 1.65 / 3.73 | 2.00 / 4.46 |
| `ics55_ecos_sram_4096x16_m16_ww` | 4096x16 | 16 | 303.4 x 148.6 | 45074 | 1.82 / 4.26 | 2.20 / 5.03 |
