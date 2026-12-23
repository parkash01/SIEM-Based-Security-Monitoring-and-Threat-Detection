# Practical Test Record

The entries below are transcribed from the Wazuh dashboard screenshots captured during the lab. Timestamps shown by the dashboard are from the screenshot period in December 2026. The exact result may differ on a later run.

| Test | Action / observation | Wazuh evidence | Result |
|---|---|---|---|
| AG-01 | Restarted the Kali Linux Wazuh agent and checked service status. | `wazuh-agent.service` reported `active (running)`. | Pass |
| SSH-01 | Reviewed an SSH invalid-user / failed-password event. | Decoder `sshd`; rule ID `5710`; level `5`; groups include `authentication_failed` and `invalid_login`. | Pass |
| SSH-02 | Reviewed a successful SSH authentication event. | Rule ID `5715`; level `3`; description `sshd: authentication success.` | Pass |
| FIM-01 | Modified `/root/fim-test/test.txt`. | Rule ID `550`; level `7`; description `Integrity checksum changed.`; `syscheck.event` = `modified`. | Pass |
| FIM-02 | Deleted `/root/fim-test/test.txt`. | Decoder `syscheck_deleted`; rule ID `553`; level `7`; description `File deleted.`; `syscheck.event` = `deleted`. | Pass |
| VULN-01 | Reviewed Vulnerability Detection dashboard. | Snapshot: 2 High, 2 Medium, 0 Critical, 0 Low, 0 Pending Evaluation. | Dashboard populated; inventory details should be rechecked before final presentation. |

## Evidence interpretation

- Rule ID and level values above are what appeared in the captured dashboard records; they are not custom rules created by this repository.
- A failed authentication event is a detection signal and should be interpreted with the source address, username, timing, and surrounding activity.
- A FIM change alert confirms a monitored file attribute/content change; it does not by itself establish malicious intent.
- Vulnerability findings should be validated in Inventory by reviewing the affected package and installed version. Dashboard counts are time-dependent.

## Evidence files

- `../evidence/ssh-invalid-user-event.webp`
- `../evidence/fim-modification-event.webp`
- `../evidence/fim-deletion-event.webp`
- `../evidence/fim-events-dashboard.webp`
- `../evidence/vulnerability-dashboard-overview.webp`
- `../evidence/vulnerability-dashboard-charts.webp`
