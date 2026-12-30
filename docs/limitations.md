# Limitations and outstanding work

- Snapshot retains existing subscription/resource IDs and SSH public keys; no private keys or PFX data included. Root files preserve addresses rather than migrating state to child modules.
- Certificate data/password unavailable from import. Supply secure certificate provisioning before any rebuild; never commit secrets.
- Resource group, diagnostic settings and shutdown schedules not independently managed by this snapshot. Backend application provisioning not automated or included.
- Log Analytics local_authentication_enabled ignored to avoid unintended update. Daily quota -1 (unlimited), retention 30 days; cost cap not verified. No alerts configured.
- Dynamic backend NIC addresses with literal pool IPs; use stable addresses or managed pool membership for a rebuild. No end-to-end TLS, public CA, application authentication, regional DR or full load test.
- No new Terraform validation performed on packaged split files; original configuration passed validation and user reported no drift. Recheck locally with original lock file and state.
- Cleanup and repository push not yet verified.
