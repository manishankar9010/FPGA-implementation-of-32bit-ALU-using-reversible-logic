# FPGA Implementation of a 32-bit ALU using Reversible Logic

A 32-bit arithmetic and logic unit built entirely from **reversible logic gates** — Peres, Feynman, Toffoli, and Fredkin — rather than conventional irreversible primitives. Reversible logic is of interest because, per Landauer's principle, computation that destroys no information dissipates no energy on that account; it is a common research direction for low-power and quantum-adjacent arithmetic.

Every operation in this ALU is implemented by composing reversible gates, and each gate exposes its **garbage outputs** so that reversibility (a bijective input-to-output mapping) is preserved.

## Architecture

The design is a two-level hierarchy:

```
alu.v                                  ← top level, 3-bit operation select
 ├── ha_peres_gate.v      (ADD)        ← built from Peres gates
 ├── subtractor.v         (SUB)        ← Feynman + Fredkin
 ├── and_gate.v           (AND)        ← Peres gate, C input tied to 0
 ├── or_gate.v            (OR)         ← De Morgan: NOT–AND–NOT chain
 ├── not_gate.v           (NOT)        ← Feynman gate, B input tied to all-ones
 ├── lshiftleft.v         (SLL)        ← wiring only
 ├── lshiftright.v        (SRL)        ← wiring only
 └── feynman_gate.v       (XOR)        ← Feynman gate used directly
```

### Module: `alu`

| Port | Dir | Width | Description |
|------|-----|-------|-------------|
| `a` | in | 32 | Operand A |
| `b` | in | 32 | Operand B |
| `sel` | in | 3 | Operation select |
| `out` | out | 32 | Result |
| `cout` | out | 1 | Carry out (ADD) / borrow (SUB) |
| `g` | out | 32 | Garbage output of the selected operation |

All eight sub-blocks are instantiated in parallel; a `case (sel)` block selects which result, carry, and garbage output is driven to the top-level ports.

### Operation select

| `sel` | Mnemonic | Operation | Implemented by |
|-------|----------|-----------|----------------|
| `000` | `add`  | A + B | `ha_peres_gate` |
| `001` | `sub`  | A − B | `subtractor` |
| `010` | `land` | A & B | `and_gate` |
| `011` | `lor`  | A \| B | `or_gate` |
| `100` | `lnot` | ~A | `not_gate` |
| `101` | `lshl` | A << 1 | `lshiftleft` |
| `110` | `lshr` | A >> 1 | `lshiftright` |
| `111` | `lxor` | A ^ B | `feynman_gate` |

## Reversible gate library

All gates are written 32 bits wide (bit-sliced) with continuous assignments.

| Gate | Inputs | Outputs | Equations |
|------|--------|---------|-----------|
| **Feynman (CNOT)** | `a, b` | `p, q` | `p = a`, `q = a ^ b` |
| **Peres** | `a, b, c` | `p, q, r` | `p = a`, `q = a ^ b`, `r = (a & b) ^ c` |
| **Toffoli (CCNOT)** | `a, b, c` | `p, q, r` | `p = a`, `q = b`, `r = c ^ (a & b)` |
| **Fredkin (CSWAP)** | `a, b, c` | `p, q, r` | `p = a`, `q = (~a & b) ^ (a & c)`, `r = (a & b) ^ (~a & c)` |

### Derived operations

- **AND** — a single Peres gate with `c` tied to `32'd0`; output `r` gives `a & b`, with `p` as garbage.
- **NOT** — a single Feynman gate with `b` tied to `32'hFFFFFFFF`; output `q` gives `~a`.
- **OR** — De Morgan's law: `a | b = ~(~a & ~b)`, built as three NOT gates around one AND gate.
- **SUB** — a Feynman gate produces the difference bit, and a Fredkin gate produces the borrow.
- **Shifts** — pure wiring (`{a[30:0], 1'b0}` and `{1'b0, a[31:1]}`); no gates required, so no garbage is generated.

## Files

| Category | Files |
|---|---|
| Top level | `alu.v`, `alu_tb.v` |
| Reversible gates | `feynman_gate.v`, `peres_gate.v`, `toffoli_gate.v`, `fredkin_gate.v` |
| Arithmetic | `ha_peres_gate.v`, `fa_peres.v`, `subtractor.v`, `full_subtractor.v` |
| Logic | `and_gate.v`, `or_gate.v`, `not_gate.v` |
| Shift | `lshiftleft.v`, `lshiftright.v`, `lshl.v` |
| Testbenches | `alu_tb.v`, `fa_peres_tb.v`, `ha_peres_gate_tb.v`, `full_subtractor_tb.v`, `subtractor_tb.v`, `not_gate_tb.v` |

## Simulation

```bash
iverilog -o alu_sim *.v -s alu_tb
vvp alu_sim
gtkwave dump.vcd
```

In Vivado, add all source files, set `alu_tb` as the simulation top, and run Behavioral Simulation.

## Design metrics

Reversible-logic designs are conventionally evaluated on three figures of merit, which are worth reporting for each operation:

- **Gate count** — number of reversible gates in the cascade.
- **Garbage outputs** — outputs present only to maintain reversibility.
- **Constant inputs** — inputs tied to a fixed 0 or 1 (ancilla bits).

## Known issues / future work

- **`ha_peres_gate.v` is currently an empty file** even though `alu.v` instantiates it for the ADD path. The design will not elaborate until this module is written — this is the first thing to fix.
- The `g` (garbage) output is not assigned in the `lshl` and `lshr` branches of the `case`, which infers a latch on `g`. Assign a default value at the top of the `always @(*)` block.
- `cout` is likewise unassigned for the logic and shift operations.
- Testbenches are directed and non-self-checking; adding expected-value comparison and a pass/fail count would make regressions detectable.
- Add synthesis results (LUT/FF utilisation, timing) for a target FPGA to quantify the cost of the reversible implementation against a conventional ALU.

## Related

See [`FPGA-implementation-of-32bit-ALU-using-reversible-logic_USING_MUX`](https://github.com/manishankar9010/FPGA-implementation-of-32bit-ALU-using-reversible-logic_USING_MUX) for a structural variant of this ALU that replaces the behavioural `case` selector with an explicit 8:1 multiplexer.

## Tools

- Verilog (IEEE 1364)
- Xilinx Vivado / Icarus Verilog
