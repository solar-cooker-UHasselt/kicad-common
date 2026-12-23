# kicad-common

[![KiCad 10](https://img.shields.io/badge/KiCad-10-314CB0)](https://www.kicad.org/download/)

Shared KiCad library for the board repos of
[solar-cooker-UHasselt](https://github.com/solar-cooker-UHasselt): the symbols,
footprints and 3D models KiCad's own library does not have. Each part is here once,
checked against its datasheet, instead of copied between boards. The parts follow KiCad's
own library conventions, the [KLC](https://klc.kicad.org/), which `just klc` checks.

## Use it in a board repo

Mount it as a git submodule, always at `kicad-common/` in the board's root, so every
path below is the same in all boards:

```bash
git submodule add https://github.com/solar-cooker-UHasselt/kicad-common.git kicad-common
```

Clone a board with its library: `git clone --recurse-submodules <board>`, or in a
clone made without it, `git submodule update --init`.

In the board's `sym-lib-table` and `fp-lib-table`, one library each, named
`solar_cooker`:

```
(lib (name "solar_cooker")(type "KiCad")(uri "${KIPRJMOD}/kicad-common/symbols/solar_cooker.kicad_sym")(options "")(descr ""))
(lib (name "solar_cooker")(type "KiCad")(uri "${KIPRJMOD}/kicad-common/footprints/solar_cooker.pretty")(options "")(descr ""))
```

A board stays on the kicad-common commit its submodule points to. A change here
reaches a board when that board updates its submodule and commits the new pointer.

### Design rules

`design-rules/` holds KiCad custom DRC rules, one file per board maker and class.
KiCad only reads `<board>.kicad_dru` next to the `.kicad_pro`, so a board keeps a
copy: `just rules` in the board repo copies the file its justfile names, and
`just check` fails when the copy differs. Change the rules here, never in KiCad's
Board Setup.

The sizes to draw with and the part codes of Eurocircuits are in
[docs/eurocircuits.md](docs/eurocircuits.md).

## Layout

| Path | What is in it |
| --- | --- |
| `symbols/solar_cooker.kicad_sym` | All symbols, one library |
| `footprints/solar_cooker.pretty/` | All footprints, one `.kicad_mod` per part |
| `solar_cooker.3dshapes/` | 3D models, `<part>.step`, referenced by the footprints as `${KIPRJMOD}/kicad-common/solar_cooker.3dshapes/<part>.step` |
| `design-rules/` | Custom DRC rules per board maker and class, `eurocircuits-proto-6c.kicad_dru` for Eurocircuits PCB proto |

## Register

Every part, where it came from and when it was checked against its datasheet.
Verified is a second check by the maintainer, against the datasheet and in a board:
`todo` until then, then the date.

| Part | Symbol | Footprint | 3D model | Source | Datasheet checked | Verified | Used in |
| --- | --- | --- | --- | --- | --- | --- | --- |
| solar_cooker_logo | | ✓ | | Unknown | n/a, a logo | todo | ds3231, bme680, max31865, microsd |
| BatteryHolder_Keystone_3000_1x12mm_SquarePad | | ✓ | ✓ | KiCad's `Battery:BatteryHolder_Keystone_3000_1x12mm` and its 3D model (CC-BY-SA 4.0), with the square negative pad of [Keystone drawing 3000 rev M](http://www.keyelco.com/product-pdf.cfm?p=777) (4 mm, at least 3.96) instead of KiCad's Ø 10.2 round one, both `+` tabs joined as jumper pads, and a courtyard 0.25 mm around the clip and the cell. It fits where KiCad's round pad would cross the board edge | 2026-12-22 | todo | testing-station |
| CD74HC4050M96 | ✓ | | | Own symbol, one box drawn as the package (KiCad's `4xxx:4050` draws six separate buffers). Checked against the [TI datasheet SCHS205I](https://www.ti.com/lit/ds/symlink/cd74hc4050.pdf) | 2026-12-21 | todo | microsd, testing-station |
| MIC5225-3.3YM5 | ✓ | | | Own symbol, from KiCad's MIC5504-3.3YM5 with the same pins. Checked against the [Microchip datasheet DS20006683](https://ww1.microchip.com/downloads/aemDocuments/documents/APID/ProductDocuments/DataSheets/MIC5225-Ultra-Low-Quiescent-Current-150mA-MicroCap-Low-Dropout-Regulator-DS20006683.pdf) | 2026-12-21 | todo | max31865 |
| MEM2061-01-188-00-A | | ✓ | ✓ | SnapEDA (GCT's CAD partner), checked against [GCT drawing MEM2061](https://gct.co/connector/mem2061) of 2015-06-15. Its model is turned by 90°, so the footprint needs no rotation | 2026-09-27 | todo | microsd, testing-station |
| 393570004 | | | ✓ | Molex STEP (2015), for KiCad's `TerminalBlock_4Ucon_1x04_P3.50mm_Horizontal` with offset 5.25 0.25 0, rotation -90 0 -180. Holes checked against [Molex SD-39357-001](https://tools.molex.com/pdm_docs/sd/393570004_sd.pdf) | 2026-09-27 | todo | max31865, testing-station |
| 500SSP1S2M2QEA | | ✓ | ✓ | Own footprint, redrawn to the KLC with pin 1 as the origin, for KiCad's `Switch:SW_SPDT`. Checked against the [E-Switch 500 series datasheet](https://configured-product-images.s3.amazonaws.com/Datasheets/500.pdf). E-Switch's model, moved to that origin | 2026-12-22 | todo | testing-station |
| XF2M-1815-1A | | ✓ | ✓ | KiCad's `Connector_FFC-FPC:Omron_XF2M-4015-1A_1x40-1MP_P0.5mm_Horizontal` (CC-BY-SA 4.0) with 18 contacts, for its `Connector_Generic_MountingPin:Conn_01x18_MountingPin`. Pads checked against the [Omron XF2M datasheet](https://omronfs.omron.com/en_US/ecb/products/pdf/en-xf3m_xf2m.pdf). Its model is turned flat, so the footprint needs no rotation | 2026-12-22 | todo | testing-station |
| TBA_1-0519 | | | ✓ | Traco STEP (2018), for KiCad's `Converter_DCDC_TRACO_TBA1-xxxx_THT` with offset -30.8 36.84 -11, rotation 0 0 -90. KiCad has no model for it. Checked against the [Traco TBA 1 datasheet](https://www.tracopower.com/products/tba1.pdf) | 2026-12-22 | todo | testing-station |
| 393570003 | | | ✓ | Molex STEP (2015), for KiCad's `TerminalBlock_4Ucon_1x03_P3.50mm_Horizontal` with offset 3.5 0.25 0, rotation -90 0 180. Holes checked against [Molex SD-39357-001](https://tools.molex.com/pdm_docs/sd/393570004_sd.pdf) | 2026-12-22 | todo | testing-station |
| ABX00087 | | | ✓ | Arduino's own [UNO R4 WiFi](https://docs.arduino.cc/hardware/uno-r4-wifi/) model (CC BY-SA 4.0), for KiCad's `PinSocket_1x08_P2.54mm_Vertical` with offset 50.5 45.5 17.5, rotation -180 0 90 | n/a, a model only | todo | testing-station |

## License

[CC BY-SA 4.0](LICENSE), copyright (C) 2026 solar-cooker-UHasselt contributors. The 3D
models from Molex, E-Switch and Traco belong to their makers and are not covered.
