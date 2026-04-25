# Lab L76: NetworkPolicy Blocking Legitimate Traffic

**Difficulty:** 🔴 Exam-realistic
**Time Target:** 12 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 06-troubleshooting
**CKA Domain:** Troubleshooting (30%)

## Scenario
A monitoring tool can't scrape an app. NetworkPolicy is the culprit. Find which one and patch it.

## Objectives
- Set up: deny-all + frontend→backend allow policies in ns `app`
- Add a `prometheus` pod in ns `monitoring` that should scrape `app/backend`
- Diagnose: prometheus → backend fails because monitoring ns isn't in the allowed-from list
- Fix by adding a namespaceSelector for monitoring

## Constraints
- Don't disable the existing policy — extend it

## Success Criteria
- Initial: prometheus → backend times out
- After fix: scrape succeeds; frontend→backend still works; nothing else gained access

## Hints (use only if stuck >5 min)
1. `from.namespaceSelector` matches namespaces by their labels. Label `monitoring` ns first.
2. Multiple `from` entries in one rule are OR'd together.
3. Use a debug pod in monitoring ns to test before/after.

## Stretch Goals
- Combine namespaceSelector with podSelector to allow only specific pods in the monitoring ns
