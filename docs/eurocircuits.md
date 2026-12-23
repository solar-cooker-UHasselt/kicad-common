# Eurocircuits

What to use when drawing a board that [Eurocircuits](https://www.eurocircuits.com) makes:
sizes and part codes. Checked on 2026-12-22.

## Board sizes

At least these, from class 6C of the
[classification](https://www.eurocircuits.com/technical-guidelines/pcb-design-guidelines/classification/),
the finest class that PCB proto accepts. The [design
rules](../design-rules/eurocircuits-proto-6c.kicad_dru) check the ones marked DRC.

| In KiCad | At least | DRC | Why |
| --- | --- | --- | --- |
| Track width | 0.15 mm | yes | limit of class 6C |
| Clearance | 0.2 mm | yes | class 6C allows 0.15 mm, we keep a margin |
| Via | 0.6 mm, hole 0.3 mm | yes | leaves a copper ring of 0.125 mm around the drill |
| Copper ring of a plated pad | 0.175 mm | yes | leaves 0.125 mm around the drill |
| Between two plated holes | 0.35 mm | yes | 0.25 mm between the drills, each 0.10 mm larger than its hole |
| Copper to a milled edge | 0.25 mm | yes | [copper layers](https://www.eurocircuits.com/technical-guidelines/pcb-design-guidelines/copper-layers/), inner layers 0.4 mm |
| Copper to a V-cut edge | 0.45 mm | no | on every layer |
| Silkscreen lines | 0.10 mm | no | thinner lines are removed |
| Silkscreen text | 1.0 mm high | no | smaller text reads badly |

The via counts on Eurocircuits making the hole up to 0.05 mm smaller, which it may do for
holes up to 0.45 mm.

## Resistors and capacitors

Eurocircuits stocks
[generic parts](https://www.eurocircuits.com/services/generic-components/). In the symbol:
Supplier `Eurocircuits`, the code as SPN, `/` as Manufacturer and MPN.

| Code | Part | Watch out |
| --- | --- | --- |
| `GPR1206470R` | resistor, 1206, 470 ohm, 1% | |
| `GPR08051K` | resistor, 0805, 1 kohm, 1% | |
| `GPC0805105` | capacitor, 0805, 1 uF | 10 and 5 zeros, in pF |
| `GPC0805106` | capacitor, 0805, 10 uF | only 10 V |
| `GPC0805106-16-X7R` | capacitor, 0805, 10 uF, 16 V, X7R | |
| `GPC0805106-20` | capacitor, 0805, 10 uF | 20 is the tolerance, not the voltage |

Upload the BOM at Eurocircuits to check availability: generic parts show as "Available".
LEDs, diodes, and single-row pin headers longer than 6 pins have no Eurocircuits code. Use a
normal manufacturer, MPN and supplier for those.
