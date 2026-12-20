---- MODULE Contract ----
\* sync: 66d2dce68123474e494d6ba12c5923b4c4783ee8
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@66d2dce
\* anchor accepted: verification/model.k:5@66d2dce
\* anchor post: verification/model.k:5@66d2dce
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,8,9}
Observed == {5,8,9}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@66d2dce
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
