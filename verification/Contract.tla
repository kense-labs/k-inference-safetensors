---- MODULE Contract ----
\* sync: b3a3c33a1cf811c3f717210db7d761fa4380544f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b3a3c33
\* anchor accepted: verification/model.k:5@b3a3c33
\* anchor post: verification/model.k:5@b3a3c33
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,8,9}
Observed == {5,8,9}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b3a3c33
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
