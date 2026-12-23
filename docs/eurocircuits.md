# Eurocircuits

What [Eurocircuits](https://www.eurocircuits.com), our board maker, offers and can make,
as far as our boards need it. Checked on 2026-12-22 on the pages linked here. Check again
before an order, as services and stock change.

## Services

| | [PCB proto](https://www.eurocircuits.com/services/pcb-proto/) | [STANDARD pool](https://www.eurocircuits.com/services/standard-pool/) |
| --- | --- | --- |
| Track and clearance | from 0.150 mm (class 6C) | from 0.100 mm |
| Solder mask | green | green, blue, black, white, red |
| Layers | 2 or 4 | up to 8 pooled, up to 16 otherwise |
| Quantity | 1 to 5 | from 1 |
| Smallest bare board | 20 x 20 mm | 5 x 5 mm |
| Lead time, bare or assembled | 3 or 6 working days | 5 or 10 working days |

Our board files say black, which only STANDARD pool makes. The DS3231 and BME680
breakouts are also smaller than PCB proto's bare board. We keep to class 6C in both.

## Production limits

The [design rules](../design-rules/eurocircuits-proto-6c.kicad_dru) hold the limits of
class 6C that KiCad can check. The class is in the
[classification table](https://www.eurocircuits.com/technical-guidelines/pcb-design-guidelines/classification/).

- **Via size.** Eurocircuits measures the copper ring from the drill, which is 0.10 mm
  larger than the finished hole. Class 6C needs a hole of at least 0.25 mm and a ring of
  0.125 mm, so a via of at least 0.6 mm (0.25 + 0.10 + 2 x 0.125).
- **Between two holes.** 0.25 mm between the drills, so 0.35 mm between plated holes in
  KiCad.
- **V-cut edges.** Copper stays 0.45 mm away, on every layer. The rules assume milled
  edges.
- **Silkscreen.** Lines under 0.10 mm are removed, and text reads well from 1.0 mm high
  ([legend print](https://www.eurocircuits.com/technical-guidelines/pcb-design-guidelines/legend-print/)).

## Generic parts

Resistors and capacitors that Eurocircuits stocks itself, in its
[generic components](https://www.eurocircuits.com/services/generic-components/). In the
symbol: Supplier `Eurocircuits`, the code as SPN, and `/` as Manufacturer and MPN.

| Code | Means |
| --- | --- |
| `GPR1206470R` | resistor, 1206, 470 ohm, always 1% |
| `GPR060310K`, `GPR08051K` | `K` or `R` is the decimal point: 10 kohm, 1 kohm |
| `GPC0805105` | capacitor, 0805, 1 uF (10 and 5 zeros, in pF) |
| `GPC0805106-16-X7R` | 10 uF, 16 V, X7R |

- **Voltage.** Look it up in the list. No voltage in the code usually means 50 V, but
  `GPC0805106` is 10 V, and in `GPC0805106-20` the 20 is the tolerance.
- **Stock** shows only when logged in.
- There are no generic LEDs or diodes in the public list, and no single-row pin header
  longer than 6 pins.

## Assembly

- One or both sides, SMD, through-hole or mixed, from 0201 chips.
- 0.25 mm between parts, 0.5 mm around connectors.
- BOM and positions as CSV or Excel. The board page of each board has its BOM.
- Fiducials: Eurocircuits adds them on the panel frame.
