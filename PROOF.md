# Proof: mnnprune

## Specification

`run(prune(T, Ws), P-Z)`: P_i = 0 if |W_i| < T, and P_i = W_i otherwise. Z is the number of zeros in P.

## Proof

**Correctness.** `cut/3` applies the threshold rule to each weight and commits. include/length count the zeros.

**Theorems.** Pruning is idempotent: surviving weights have |W| ≥ T and are kept again, and zeros stay zero. A higher threshold prunes a superset of the weights, so the number of zeros does not decrease. Both are lemmas.

**Determinism.** The cut in `cut/3`.

## Lemmas (machine-checked on all 200 pairs)

- `survivors_unchanged`
- `sparsity_monotone`
- `idempotent`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
