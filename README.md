# mnnprune

Magnitude pruning for neuronet weights

Prunes a weight vector by setting every weight whose magnitude is below a threshold T to zero. It returns the sparse weights and the number of zeros, which is the first step in turning a network into readable rules.

Based on: mnns (Manual Neuronets), RENN

## Usage

```prolog
?- consult('mnnprune.pl').

?- run(prune(0,[0]), Out).
Out = [0]-1.

?- run(prune(5,[4,5,(-5),(-4)]), Out).
Out = [0,5,(-5),0]-2.

?- run(prune(2,[(-19),0,(-16),(-11),(-3),(-9),(-13),(-11),18,13]), Out).
Out = [(-19),0,(-16),(-11),(-3),(-9),(-13),(-11),18,13]-1.

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `mnnprune.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
