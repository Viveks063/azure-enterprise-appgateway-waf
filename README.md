# Azure Enterprise Application Delivery & Web Security

Production-oriented Azure lab, Central India. Built manually, tested through CLI, then adopted into Terraform. Not a turnkey deployment.

```mermaid
flowchart TD
 U[Client] -->|HTTP 80| R[301 redirect]
 R --> G[Application Gateway WAF v2 HTTPS 443]
 U -->|HTTPS 443| G
 G -->|products| A[Private VM 01]
 G -->|orders| B[Private VM 02]
 G -->|default pool| A
 G -->|default pool| B
 G --> L[Log Analytics]
```

## Results
- 20 sampled requests: HTTP 200, ten per backend.
- Backend service outage: ten sampled requests succeeded via surviving default-pool backend; both hosts recovered.
- Path routing: 18 successful sampled requests across products, orders and default endpoints.
- WAF Prevention: controlled SQL injection and XSS requests returned 403; benign request returned 200.
- HTTPS: TLS 1.3, HTTP/2, explicitly trusted self-signed certificate; HTTP redirect preserved path and query.
- Terraform: ten imported resources; user-reported final no-change plan with one ignored attribute.

See [architecture](docs/architecture.md), [security](docs/security.md), [incident RCA](docs/incident-rca.md), [runbook](docs/runbook.md), and [limitations](docs/limitations.md).

## Terraform layout
`network.tf`, `compute.tf`, `gateway.tf`, `security.tf`, `monitoring.tf`, `providers.tf`. Root resource addresses preserved. This is an adoption snapshot with existing Azure IDs, not reusable child modules. Keep the original provider lock file locally and commit it. Do not apply to an empty state.
