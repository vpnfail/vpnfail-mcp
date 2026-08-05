# Quotas

The public beta applies limits per source IP address. The current limits are:

| Window | Limit |
| --- | ---: |
| Hour | 250 requests |
| Day | 1,000 requests |
| Week | 5,000 requests |
| Rolling 30 days | 10,000 requests |

Two in-flight `scrape` requests are allowed per source IP address. Returned content is limited to 2 MiB.

Use the `usage` tool to inspect the current state seen by the service. Limits can change during the public beta; the live `usage` response is authoritative.
