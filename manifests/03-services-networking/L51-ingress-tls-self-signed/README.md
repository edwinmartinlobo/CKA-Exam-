# Lab L51: Ingress TLS Termination (Self-Signed Cert)

**Difficulty:** 🟡 Intermediate
**Time Target:** 12 min (after drilling — first attempts will take 2–3× longer)
**Topic:** 03-services-networking
**CKA Domain:** Services & Networking (20%)

## Scenario
Terminate HTTPS at the ingress, deliver plaintext to backend pods.

## Objectives
- Generate self-signed cert + key for `secure.local`
- Create Secret `tls-secure` (type kubernetes.io/tls)
- Create Ingress with TLS section referencing `tls-secure` and host `secure.local`
- Curl `https://secure.local/` (with `-k` because self-signed)

## Constraints
- No external CA — self-signed only

## Success Criteria
- `curl -k --resolve secure.local:443:127.0.0.1 https://secure.local/` returns 200
- Cert details (`openssl s_client`) show our self-signed cert

## Hints (use only if stuck >5 min)
1. `openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout tls.key -out tls.crt -subj '/CN=secure.local'`.
2. `kubectl create secret tls tls-secure --cert=tls.crt --key=tls.key`.
3. Ingress.spec.tls: `[{hosts: [secure.local], secretName: tls-secure}]`.

## Stretch Goals
- Replace with a cert-manager-issued LetsEncrypt staging cert
