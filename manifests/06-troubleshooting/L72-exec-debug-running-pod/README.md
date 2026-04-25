# Lab L72: Pod Running but App Broken — `kubectl exec` Debug

**Difficulty:** 🟡 Intermediate
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
The pod is healthy by K8s metrics, but the app inside is misbehaving.

## Objectives
- Deploy nginx with a broken config (e.g., misformatted nginx.conf via ConfigMap)
- Pod is Running but service returns 502 or connection refused
- Exec into the pod, inspect logs / processes / curl localhost
- Identify the bad config and fix it

## Constraints
- Use only `kubectl exec` and `kubectl logs` — no editor changes from outside until you've found the cause

## Success Criteria
- You identify the bad line in the config
- Fix in the ConfigMap, reload nginx (or restart pod), service works

## Hints (use only if stuck >5 min)
1. `kubectl exec -it <pod> -- sh` for an interactive shell.
2. Inside: `ps`, `cat /etc/nginx/nginx.conf`, `nginx -t` (config test).
3. `kubectl logs <pod>` may show nginx's startup errors.

## Stretch Goals
- Use `kubectl debug -it <pod> --image=busybox` for cases where the pod's image lacks debug tools
