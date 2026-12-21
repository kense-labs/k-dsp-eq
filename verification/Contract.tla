---- MODULE Contract ----
\* sync: 74a633cf0d577d77d2e719175b0850ccc8998a8d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@74a633c
\* anchor accepted: verification/model.k:5@74a633c
\* anchor post: verification/model.k:5@74a633c
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3}
Observed == {3}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@74a633c
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
