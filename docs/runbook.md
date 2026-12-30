# Operations runbook

Use authenticated Azure CLI. Inspect backend health with `az network application-gateway show-backend-health -g rg-appgateway-waf-lab -n agw-enterprise-prod`. Check VM power state and systemd service via Azure Run Command if unhealthy. Query `AGWFirewallLogs` by TransactionId and RuleId; correlate with `AGWAccessLogs`. Review TotalRequests, FailedRequests, HealthyHostCount and CapacityUnits. Four failed requests were observed in one metrics bucket; cause not established.

For existing imported state only: `terraform init`, `terraform validate`, `terraform plan`. Never apply an unexpected change. Keep state and plans private. For cleanup after approval, `az group delete -n rg-appgateway-waf-lab --yes`, then `az group exists -n rg-appgateway-waf-lab` must return false. Check remaining subscription resources and Cost Management. Deletion is irreversible and removes logs and VM disks; historical charges remain.
