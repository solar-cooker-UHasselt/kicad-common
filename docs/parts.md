# Part details

Where each part comes from, and when it was checked against its datasheet.

The maintainer's second check, against the datasheet and in a board, is still to do for
every part.

## Symbols

### CD74HC4050M96

- **Source:** own symbol, one box drawn as the package
- **Why not KiCad's:** its `4xxx:4050` draws six separate buffers
- **Datasheet:** [TI SCHS205I](https://www.ti.com/lit/ds/symlink/cd74hc4050.pdf)
- **Checked:** 2026-12-21

### MIC5225-3.3YM5

- **Source:** own symbol, from KiCad's MIC5504-3.3YM5 with the same pins
- **Datasheet:** [Microchip DS20006683](https://ww1.microchip.com/downloads/aemDocuments/documents/APID/ProductDocuments/DataSheets/MIC5225-Ultra-Low-Quiescent-Current-150mA-MicroCap-Low-Dropout-Regulator-DS20006683.pdf)
- **Checked:** 2026-12-21

## Footprints

### MEM2061-01-188-00-A

- **Source:** SnapEDA, the CAD partner of GCT
- **3D model:** turned by 90°, so the footprint needs no rotation
- **Datasheet:** [GCT drawing MEM2061](https://gct.co/connector/mem2061) of 2015-06-15
- **Checked:** 2026-09-27

### Keystone 3000

- **File:** `BatteryHolder_Keystone_3000_1x12mm_SquarePad`
- **Source:** KiCad's `Battery:BatteryHolder_Keystone_3000_1x12mm` and its 3D model (CC-BY-SA 4.0)
- **Negative pad:** square, 4 mm (at least 3.96). KiCad's round one of 10.2 mm would cross the board edge
- **Positive tabs:** joined as jumper pads
- **Courtyard:** 0.25 mm around the clip and the cell
- **Datasheet:** [Keystone drawing 3000 rev M](http://www.keyelco.com/product-pdf.cfm?p=777)
- **Checked:** 2026-12-22

### 500SSP1S2M2QEA

- **Source:** own footprint, redrawn to KiCad's conventions, the [KLC](https://klc.kicad.org/), with pin 1 as the origin
- **Symbol:** KiCad's `Switch:SW_SPDT`
- **3D model:** from E-Switch, moved to that origin
- **Datasheet:** [E-Switch 500 series](https://configured-product-images.s3.amazonaws.com/Datasheets/500.pdf)
- **Checked:** 2026-12-22

### XF2M-1815-1A

- **Source:** KiCad's `Connector_FFC-FPC:Omron_XF2M-4015-1A_1x40-1MP_P0.5mm_Horizontal` (CC-BY-SA 4.0), with 18 contacts
- **Symbol:** KiCad's `Connector_Generic_MountingPin:Conn_01x18_MountingPin`
- **3D model:** turned flat, so the footprint needs no rotation
- **Datasheet:** [Omron XF2M](https://omronfs.omron.com/en_US/ecb/products/pdf/en-xf3m_xf2m.pdf)
- **Checked:** 2026-12-22

### solar_cooker_logo

- **Source:** unknown

## 3D models

For footprints KiCad already has. The offset and rotation go in the footprint's 3D model
settings.

| Part | KiCad footprint | Offset | Rotation | Source | Checked |
| --- | --- | --- | --- | --- | --- |
| 393570003 | `TerminalBlock_4Ucon_1x03_P3.50mm_Horizontal` | 3.5 0.25 0 | -90 0 180 | Molex, 2015, [drawing](https://tools.molex.com/pdm_docs/sd/393570004_sd.pdf) | 2026-12-22 |
| 393570004 | `TerminalBlock_4Ucon_1x04_P3.50mm_Horizontal` | 5.25 0.25 0 | -90 0 -180 | Molex, 2015, [drawing](https://tools.molex.com/pdm_docs/sd/393570004_sd.pdf) | 2026-09-27 |
| TBA_1-0519 | `Converter_DCDC_TRACO_TBA1-xxxx_THT` | -30.8 36.84 -11 | 0 0 -90 | Traco, 2018, [datasheet](https://www.tracopower.com/products/tba1.pdf) | 2026-12-22 |
| ABX00087 | `PinSocket_1x08_P2.54mm_Vertical` | 50.5 45.5 17.5 | -180 0 90 | [Arduino](https://docs.arduino.cc/hardware/uno-r4-wifi/), CC BY-SA 4.0 | model only |
