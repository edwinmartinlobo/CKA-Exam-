# Lab L32: Secret: Env Var + File Mount

**Difficulty:** 🟢 Foundational
**Time Target:** 8 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
A pod needs a database password — once as env var, once as a file (some libs require file-based credentials).

## Objectives
- Create Secret `db-creds` with `--from-literal=password=s3cret`
- Mount in pod `app`: env var `DB_PASSWORD` from the secret AND volume mount at `/etc/secrets/db-creds`
- Verify both forms inside the pod

## Constraints
- Don't put the password in plain YAML — use the imperative form

## Success Criteria
- `kubectl exec app -- printenv DB_PASSWORD` prints `s3cret`
- `kubectl exec app -- cat /etc/secrets/db-creds/password` prints `s3cret`

## Hints (use only if stuck >5 min)
1. Secrets use base64 encoding in YAML — but `--from-literal` handles that for you.
2. Env: `valueFrom.secretKeyRef.{name,key}`.
3. Volume: `secret.secretName: db-creds` (no `key:` mounts all keys as files).

## Stretch Goals
- Use `stringData` instead of `data` in YAML to avoid base64 in source files
