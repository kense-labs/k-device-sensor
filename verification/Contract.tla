---- MODULE Contract ----
\* sync: b93a9bc2f4469b27681a9e1701f69a3ea878d03d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b93a9bc
\* anchor accepted: verification/model.k:5@b93a9bc
\* anchor post: verification/model.k:5@b93a9bc
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {17,18,19}
Observed == {17,18,19}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b93a9bc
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
