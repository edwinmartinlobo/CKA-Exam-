# CKA Study Sequencing — 9-Week Plan

This is the order to attack the 87 labs. Don't try to go in numerical order —
follow this sequence so each week builds on the last.

| Week | Focus | Labs |
|------|-------|------|
| 1 | Pods, imperative, basic workloads | L01–L05, L23–L26 |
| 2 | ConfigMaps/Secrets, Services basics | L31–L33, L43–L48 |
| 3 | Storage, StatefulSets | L60–L68, L27–L30 |
| 4 | RBAC, Scheduling | L06–L10, L34–L42 |
| 5 | Networking deep: Ingress, NetworkPolicy, DNS, Gateway | L49–L59 |
| 6 | Cluster admin: kubeadm, upgrade, etcd, Helm/Kustomize | L11–L22 |
| 7 | Troubleshooting + first Killer.sh attempt | L69–L87 |
| 8 | Re-do Killer.sh wrong answers + KodeKloud mocks + doc nav drills | — |
| 9 | Second Killer.sh attempt + final mock cluster scenarios + exam | — |

## Per-Week Tactics

- **Mon–Thu**: 1–2 labs/day, deliberately. First attempt without hints; second attempt timed.
- **Fri**: Re-drill any 🔁 from the week (target: hit the time budget without hints).
- **Sat**: Read official docs for the week's domain — kubernetes.io. Practice navigation.
- **Sun**: Off OR one mock scenario (combine 3–5 labs into a single timed session).

## Re-Drill Discipline

A lab counts as ✅ when:
1. You complete it within the time target.
2. You used zero hints.
3. You can explain WHY each step worked, not just the kubectl incantation.

If any of those fail, mark it 🔁 and re-drill within 48 hours.

## Killer.sh Strategy

- Buy the 36-hour CKA simulator window in week 7 (after L87).
- First attempt: full timed run, no Googling. Expect 40–60% — that's normal.
- Within the 36-hour window, re-do every wrong answer until you can solo it.
- Buy a second window for week 9 — target 90%+.
