# Grade Calculator (SAP ABAP)

A standalone SAP ABAP executable report (`Z_K_ODEV2`) that computes a student's weighted course average from two midterms and a final exam and evaluates pass/fail status.

## Features

- **Mandatory Selection Screen (`Block B1`)**: Collects student ID (`P_OG_ID`), first name (`P_OG_AD`), last name (`P_OG_SAD`), Midterm 1 (`P_VIZE1`), Midterm 2 (`P_VIZE2`), and Final (`P_FINAL`) with 2-decimal precision.
- **Weighted Average Formula**:
  $$\text{Average} = (0.20 \times \text{Midterm 1}) + (0.20 \times \text{Midterm 2}) + (0.60 \times \text{Final})$$
- **Pass / Fail Evaluation**: Passes only when both `P_FINAL >= 50` and `Average >= 50`.
- **Formatted List Output**: Displays student info, individual exam scores, computed average, and final status via `WRITE` and `ULINE`.

## Repository Contents

- `Z_K_ODEV2.abap` — Executable ABAP report source code.

## How to Run in SAP GUI

1. Open transaction `SE38` (or `SE80`).
2. Create an executable program named `Z_K_ODEV2` and paste the contents of `Z_K_ODEV2.abap`.
3. Maintain Text Symbol `TEXT-001` and Selection Texts for the parameters.
4. Activate (`Ctrl+F3`) and execute (`F8`).
