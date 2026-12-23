# kicad-common

[![KiCad 10](https://img.shields.io/badge/KiCad-10-314CB0)](https://www.kicad.org/download/)

Shared KiCad library for the
[solar cooker boards](https://github.com/solar-cooker-UHasselt): the parts KiCad does not
have itself.

## Parts

### Symbols

| Part | What it is | Used in |
| --- | --- | --- |
| [CD74HC4050M96](https://www.ti.com/lit/ds/symlink/cd74hc4050.pdf) | Level shifter, 5 V to 3.3 V | [microsd](https://github.com/solar-cooker-UHasselt/kicad-adafruit-microsd), [testing-station](https://github.com/solar-cooker-UHasselt/kicad-testing-station) |
| [MIC5225-3.3YM5](https://ww1.microchip.com/downloads/aemDocuments/documents/APID/ProductDocuments/DataSheets/MIC5225-Ultra-Low-Quiescent-Current-150mA-MicroCap-Low-Dropout-Regulator-DS20006683.pdf) | Voltage regulator, 3.3 V | [max31865](https://github.com/solar-cooker-UHasselt/kicad-adafruit-max31865) |

### Footprints

| Part | What it is | Used in |
| --- | --- | --- |
| [MEM2061-01-188-00-A](https://gct.co/connector/mem2061) | microSD card holder | [microsd](https://github.com/solar-cooker-UHasselt/kicad-adafruit-microsd), [testing-station](https://github.com/solar-cooker-UHasselt/kicad-testing-station) |
| [Keystone 3000](http://www.keyelco.com/product-pdf.cfm?p=777) | Coin cell holder, CR1220 | [testing-station](https://github.com/solar-cooker-UHasselt/kicad-testing-station) |
| [500SSP1S2M2QEA](https://configured-product-images.s3.amazonaws.com/Datasheets/500.pdf) | Slide switch | [testing-station](https://github.com/solar-cooker-UHasselt/kicad-testing-station) |
| [XF2M-1815-1A](https://omronfs.omron.com/en_US/ecb/products/pdf/en-xf3m_xf2m.pdf) | LCD connector, 18 pins | [testing-station](https://github.com/solar-cooker-UHasselt/kicad-testing-station) |
| solar_cooker_logo | Our logo | [ds3231](https://github.com/solar-cooker-UHasselt/kicad-adafruit-ds3231), [bme680](https://github.com/solar-cooker-UHasselt/kicad-adafruit-bme680), [max31865](https://github.com/solar-cooker-UHasselt/kicad-adafruit-max31865), [microsd](https://github.com/solar-cooker-UHasselt/kicad-adafruit-microsd) |

### 3D models

| Part | What it is | Used in |
| --- | --- | --- |
| [393570003](https://tools.molex.com/pdm_docs/sd/393570004_sd.pdf) | Screw terminal, 3 pins | [testing-station](https://github.com/solar-cooker-UHasselt/kicad-testing-station) |
| [393570004](https://tools.molex.com/pdm_docs/sd/393570004_sd.pdf) | Screw terminal, 4 pins | [max31865](https://github.com/solar-cooker-UHasselt/kicad-adafruit-max31865), [testing-station](https://github.com/solar-cooker-UHasselt/kicad-testing-station) |
| [TBA_1-0519](https://www.tracopower.com/products/tba1.pdf) | Converter, 5 V to 9 V | [testing-station](https://github.com/solar-cooker-UHasselt/kicad-testing-station) |
| [ABX00087](https://docs.arduino.cc/hardware/uno-r4-wifi/) | Arduino UNO R4 WiFi | [testing-station](https://github.com/solar-cooker-UHasselt/kicad-testing-station) |

Where each part comes from: [part details](docs/parts.md).

## Commands

### In a board

Clone a board with this library:

```bash
git clone --recurse-submodules https://github.com/solar-cooker-UHasselt/kicad-testing-station.git
```

Get the library afterwards:

```bash
git submodule update --init
```

Update the library in a board:

```bash
git submodule update --remote kicad-common
```

Then commit `kicad-common` in the board.

Copy the design rules to a board:

```bash
just rules
```

- Change the rules in this repo, never in KiCad's Board Setup.
- Sizes and part codes: [Eurocircuits](docs/eurocircuits.md).

### In this repo

Check the parts:

```bash
just klc
```

## New board

Add the library, in the board's folder:

```bash
git submodule add https://github.com/solar-cooker-UHasselt/kicad-common.git kicad-common
```

Add to `sym-lib-table`:

```
(lib (name "solar_cooker")(type "KiCad")(uri "${KIPRJMOD}/kicad-common/symbols/solar_cooker.kicad_sym")(options "")(descr ""))
```

Add to `fp-lib-table`:

```
(lib (name "solar_cooker")(type "KiCad")(uri "${KIPRJMOD}/kicad-common/footprints/solar_cooker.pretty")(options "")(descr ""))
```

## License

[CC BY-SA 4.0](LICENSE). The 3D models from Molex, E-Switch and Traco belong to
their makers and are not covered.
