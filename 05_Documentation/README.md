# Swynex VLSI Design Internship – Task 01: Specify Logic

## Objective
Specify the supplied fictional digital-controller logic, provide a truth table, document clock/reset assumptions, and prepare validation evidence.

## Supplied inputs
- `01_Original_Input/practice-data.csv` – 16 records, six fields.
- `01_Original_Input/data-dictionary.csv` – field names and meanings.
- `01_Original_Input/validation-template.csv` – three requested validation categories.

The original CSVs are preserved unchanged. The Excel workbook is a separate working deliverable.

## Logic derived from supplied data
For binary inputs, all 16 supplied rows agree with:

`output_y = (~reset) & enable & input_a & input_b`

The output is 1 only for reset=0, enable=1, input_a=1, input_b=1. All other supplied combinations produce 0. The workbook's `Truth Table` sheet lists the original expected output beside an independently derived output for comparison.

## Clock/reset assumptions for the proposed RTL
- One clock, active on the rising edge.
- Active-high synchronous reset.
- At a rising edge with reset=1, output_y becomes 0.
- Otherwise, output_y captures enable & input_a & input_b.
- The CSV does not contain a clock field or specify reset timing. These are documented design assumptions, not facts inferred from the CSV. Confirm with the task supervisor if a different reset convention is required.

## Tools
- Microsoft Excel (or compatible spreadsheet application) to inspect the CSVs and open `02_Working_Files/Swynex_Task01_Logic_Specification.xlsx`.
- Verilog simulator for `06_RTL/digital_controller.v` and `06_RTL/tb_digital_controller.v` (for example, Icarus Verilog, Questa, or Vivado Simulator).

## Run RTL simulation
With Icarus Verilog installed, from the project root run:

```bash
iverilog -g2012 -o task01_sim 06_RTL/digital_controller.v 06_RTL/tb_digital_controller.v
vvp task01_sim
```

The testbench checks normal operation, an unknown/missing input represented by `X`, reset assertion, and all 16 binary combinations from the supplied truth-table data. Save the actual simulator console output in `04_Evidence/` and update the `Validation Plan` sheet's observed/pass_fail/evidence fields only after execution.

## Validation interpretation
- T01: reset=0, enable=1, input_a=1, input_b=1; expected output=1.
- T02: input_a is unknown (`X`) in four-state simulation; expected output is unknown (`X`). This models missing/unknown digital data for simulation only. It is not a physical voltage level and should not be silently converted to 0.
- T03: reset=1; expected output=0 at the active clock edge.

## Limitations
- The source data defines only binary input combinations and expected outputs; it does not define clock period, reset synchrony, output latency, or physical timing.
- Synchronous reset and rising-edge operation are proposed assumptions for the RTL example.
- The supplied CSV does not specify how missing values should be handled. `X` is used as a simulation-only representation in T02; a real interface would need an explicit validity/error policy.
- The truth table is the required deliverable. RTL is an additional learning/verification artifact requested for this working package.

## Submission checklist
- [x] Original CSV inputs preserved.
- [x] Truth table workbook created and source rows cross-checked.
- [x] Clock/reset assumptions documented.
- [x] Verilog RTL and self-checking testbench created.
- [ ] Run simulator and save actual output log/screenshot.
- [ ] Update validation observed results and PASS/FAIL based on real simulation evidence.
- [ ] Reopen workbook and verify all files before submitting.
