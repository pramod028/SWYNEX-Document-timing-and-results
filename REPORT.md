# Simulation Report: Digital Controller (SWYNEX Task 4)

All data is synthetic. This is a functional simulation, **not a physical timing signoff**.

## Design and workflow
`out = ~reset & enable & input_a & input_b` (combinational, no clock)

practice-data.csv and synthetic-cases.csv -> tb_controller.v -> results.csv, simulation.log, waveform.vcd -> timing_waveform.png and this report

## Timing assumptions
- Time unit and precision: 1 ns / 1 ns.
- A new input case is applied every 10 ns.
- The output is compared 10 ns after the inputs are applied.
- The design has no delays, so in simulation `out` changes at the same time as its inputs.
- The 10 ns step is a testbench choice. It is not a measured delay or a maximum frequency.
- No clock, so setup time, hold time and clock skew do not apply to this module.
- No synthesis timing, place-and-route, constraints or hardware measurement was done.

## Waveform
![Timing diagram](timing_waveform.png)

Plotted from results.csv (one value per 10 ns case). `out` is shown as `observed`.

## Results: 19/19 passed
| Case | Time (ns) | reset | enable | a | b | expected | observed | Result |
|---|---|---|---|---|---|---|---|---|
| T01 | 0-10 | 0 | 0 | 0 | 0 | 0 | 0 | PASS |
| T02 | 10-20 | 0 | 0 | 0 | 1 | 0 | 0 | PASS |
| T03 | 20-30 | 0 | 0 | 1 | 0 | 0 | 0 | PASS |
| T04 | 30-40 | 0 | 0 | 1 | 1 | 0 | 0 | PASS |
| T05 | 40-50 | 0 | 1 | 0 | 0 | 0 | 0 | PASS |
| T06 | 50-60 | 0 | 1 | 0 | 1 | 0 | 0 | PASS |
| T07 | 60-70 | 0 | 1 | 1 | 0 | 0 | 0 | PASS |
| T08 | 70-80 | 0 | 1 | 1 | 1 | 1 | 1 | PASS |
| T09 | 80-90 | 1 | 0 | 0 | 0 | 0 | 0 | PASS |
| T10 | 90-100 | 1 | 0 | 0 | 1 | 0 | 0 | PASS |
| T11 | 100-110 | 1 | 0 | 1 | 0 | 0 | 0 | PASS |
| T12 | 110-120 | 1 | 0 | 1 | 1 | 0 | 0 | PASS |
| T13 | 120-130 | 1 | 1 | 0 | 0 | 0 | 0 | PASS |
| T14 | 130-140 | 1 | 1 | 0 | 1 | 0 | 0 | PASS |
| T15 | 140-150 | 1 | 1 | 1 | 0 | 0 | 0 | PASS |
| T16 | 150-160 | 1 | 1 | 1 | 1 | 0 | 0 | PASS |
| S01 | 160-170 | 0 | 1 | 1 | x | x | x | PASS |
| S02 | 170-180 | 1 | 1 | 1 | x | 0 | 0 | PASS |
| S03 | 180-190 | 0 | 1 | z | 1 | x | x | PASS |

## Observations
- The output is 1 only in T08 (70-80 ns).
- reset=1 keeps the output at 0, including when input_b is missing (S02).
- A missing or floating input can give an unknown output (S01, S03).

## Three validation cases
| Type | Case | Expected | Observed | Evidence |
|---|---|---|---|---|
| Normal | T08 | 1 | 1 | simulation.log |
| Missing input | S01 | x | x | simulation.log |
| Constraint violation (input_a = z) | S03 | x | x | simulation.log |

## Limitations
- x and z results exist only in simulation; real hardware reads 0 or 1.
- Glitches and real gate or routing delays are not modelled.
