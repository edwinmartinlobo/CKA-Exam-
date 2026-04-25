# Lab L31: ConfigMap from Literal/File/EnvFile, Three Mount Styles

**Difficulty:** 🟢 Foundational
**Time Target:** 10 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 02-workloads
**CKA Domain:** Workloads & Scheduling (15%)

## Scenario
ConfigMaps decouple config from images. You must know all the creation forms and all the consumption forms.

## Objectives
- Create three ConfigMaps in ns `default`:
-   - `cm-literal` from `--from-literal=color=blue`
-   - `cm-file` from a local file `app.conf`
-   - `cm-env` from a `.env` file with `--from-env-file`
- Create one pod that mounts all three: cm-literal as env vars, cm-file as a volume, cm-env as `envFrom`

## Constraints
- All in one pod, three different consumption styles

## Success Criteria
- `kubectl exec` into the pod shows env vars from cm-literal and cm-env
- Mounted file `/etc/config/app.conf` matches the original

## Hints (use only if stuck >5 min)
1. `envFrom: configMapRef: name: cm-env` injects every key in cm-env as an env var.
2. Volume mount: `spec.volumes` points to the configmap, `volumeMounts` mounts it at a path.
3. `--from-env-file` parses `KEY=VALUE` lines.

## Stretch Goals
- Use `subPath` to mount a single key as a file at a specific filename
