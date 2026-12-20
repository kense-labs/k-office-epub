---- MODULE Contract ----
\* sync: 342f0edbba6f4f6fcb643a06eeca83e2c8df3d68
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@342f0ed
\* anchor accepted: verification/model.k:5@342f0ed
\* anchor post: verification/model.k:5@342f0ed
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9,11,13,15,17,19,21,23}
Observed == {7,8,9,11,13,15,17,19,21,23}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@342f0ed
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
