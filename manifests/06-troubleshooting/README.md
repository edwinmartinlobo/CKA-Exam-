# 06 — Troubleshooting

Practice scope: pod failures (CrashLoopBackOff, ImagePullBackOff, Pending, OOMKilled),
node NotReady, control-plane component failures, DNS issues, networking,
events analysis, log analysis, kubectl debug (ephemeral containers).

Quick triage: `kubectl describe pod X` → events, `kubectl logs X --previous`,
`kubectl get events --sort-by=.lastTimestamp`.
