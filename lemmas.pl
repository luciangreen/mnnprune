% Machine-checked lemmas for mnnprune: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(survivors_unchanged).
lemma_name(sparsity_monotone).
lemma_name(idempotent).

lemma(survivors_unchanged, prune(T, Ws), P-_) :- maplist(kept_or_zero(T), Ws, P).
lemma(sparsity_monotone, prune(T, Ws), _-Z) :- T1 is T + 1, run(prune(T1, Ws), _-Z1), Z1 >= Z.
lemma(idempotent, prune(T, _), P-Z) :- run(prune(T, P), P2-Z2), P2 == P, Z2 =:= Z.
kept_or_zero(T, W, P) :- ( abs(W) < T -> P =:= 0 ; P =:= W ).
