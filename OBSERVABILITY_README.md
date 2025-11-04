
# Observability

This document outlines the recommended alerts and SLOs for the Muta app.

## Recommended Alerts

- **Crash-free users drop > 3% (24h):** This alert will notify the team if the percentage of crash-free users drops by more than 3% in a 24-hour period.
- **New top crash > 10 occurrences/hour:** This alert will notify the team if a new crash occurs more than 10 times in an hour.
- **API error rate > 5% for 15 minutes for key endpoints (login/checkout):** This alert will notify the team if the error rate for key endpoints like login and checkout exceeds 5% for 15 minutes.
- **P95 latency for checkout/login increases > 2x baseline for 30 minutes:** This alert will notify the team if the 95th percentile latency for checkout and login increases by more than double the baseline for 30 minutes.

## SLOs

- **/login success rate >= 99.5% (30d rolling):** The login success rate should be at least 99.5% over a 30-day rolling period.
- **99% crash-free users (7d rolling):** 99% of users should be crash-free over a 7-day rolling period.
