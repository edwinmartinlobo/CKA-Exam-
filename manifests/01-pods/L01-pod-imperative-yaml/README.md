# Lab L01: Create a Pod Imperatively, Regenerate as YAML

**Difficulty:** 🟢 Foundational
**Time Target:** 3 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 01-pods
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
In the exam, typing speed is everything. You must produce a valid pod manifest in <30s without recalling full YAML structure.

## Objectives
- Create a pod named `web` in namespace `default` running `nginx:1.25`, imperatively
- Regenerate the equivalent YAML using the `$do` shortcut — no editor, no hand-typing
- Save to `pod.yaml`, delete the live pod, and recreate it from the file

## Constraints
- Use only imperative kubectl; no editor for the manifest
- Generated YAML must apply cleanly with no errors

## Success Criteria
- `kubectl get pod web -o jsonpath='{.spec.containers[0].image}'` prints `nginx:1.25`
- `pod.yaml` exists and `kubectl apply -f pod.yaml` succeeds after deleting the live pod

## Hints (use only if stuck >5 min)
1. What does `$do` expand to? Check `~/.zshrc`.
2. `kubectl run --help` shows `--dry-run` and `-o yaml` flags.
3. Pattern: `kubectl run <name> --image=<img> $do > pod.yaml`

## Stretch Goals
- Add `--labels='app=web,tier=frontend'` and verify in the YAML
- Repeat for a `Deployment` instead of a Pod with `kubectl create deploy`
