%% mnnprune - Magnitude pruning for neuronet weights
%% Based on: mnns (Manual Neuronets), RENN
%% Author: Lucian Green, with Claude (Opus 5.5)

run(prune(T, Ws), Pruned-Zeros) :-
    maplist(cut(T), Ws, Pruned),
    include(==(0), Pruned, Zs), length(Zs, Zeros).

cut(T, W, 0) :- abs(W) < T, !.
cut(_, W, W).
