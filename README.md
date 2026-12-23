# SIEM-Based Security Monitoring & Threat Detection System

A student cybersecurity lab project using **Wazuh** to centralise endpoint telemetry, review authentication activity, monitor file integrity, and identify known software vulnerabilities.

> **Lab scope:** This repository documents a controlled virtual lab. Run the demonstrations only on systems you own or are explicitly authorised to administer. The evidence reflects the lab state at the time each screenshot was captured; alert counts and vulnerability findings can change after updates or rescans.

## Project objectives

- Enrol a Linux endpoint agent with a central Wazuh manager.
- Collect and review SSH authentication events.
- Monitor a dedicated test directory for file changes and deletions.
- Review vulnerability inventory and severity summaries in Wazuh.
- Preserve screenshots and concise test notes for repeatable validation.

## Architecture observed in the lab

```text
Kali Linux endpoint (Wazuh agent)
        |  agent telemetry
        v
Wazuh manager / indexer (central VM)
        |
        v
Wazuh Dashboard (analyst review)
```

The lab screenshots show the Wazuh manager at a private lab address and the Kali endpoint registered as `Kali-Linux`. Replace private IPs and hostnames with your own values if you reproduce the lab. Do not publish credentials, enrollment keys, tokens, or externally reachable management addresses.

## Implemented and observed modules

| Module | Observed evidence | Notes |
|---|---|---|
| Agent connectivity | Agent service status screenshot / dashboard agent name | Kali-Linux agent was active after restart. |
| SSH authentication monitoring | `sshd` event details | Failed login / invalid-user event observed (rule 5710, level 5). Successful authentication event was also observed (rule 5715, level 3). |
| File Integrity Monitoring | `syscheck` event details | File modification observed (rule 550, level 7); file deletion observed (rule 553, level 7). |
| Vulnerability detection | Vulnerability Detection dashboard | Snapshot showed 2 High and 2 Medium findings; 0 Critical, 0 Low, and 0 Pending. Recheck inventory before treating counts as current. |

## Repository layout

```text
configuration/   Sanitised example configuration snippets
scripts/         Safe local FIM demonstration and service checks
docs/            Implementation notes and test record
evidence/        Selected Wazuh screenshots
```

## Prerequisites

- A Wazuh manager/dashboard deployment.
- A Linux endpoint with the Wazuh agent enrolled and connected.
- `systemd` on the endpoint for the included service-status helper.
- Administrator/root access only where required for the monitored test directory.

## Agent checks

On the monitored Linux endpoint:

```bash
sudo systemctl status wazuh-agent
sudo systemctl restart wazuh-agent
sudo systemctl status wazuh-agent
```

Use the Wazuh dashboard to confirm the endpoint is connected. The included `scripts/check-agent.sh` prints the service status and agent version when available.

## File Integrity Monitoring demonstration

The example configuration in `configuration/agent-ossec.conf.example` shows the relevant `syscheck` directory entry. Merge the snippet into the appropriate existing `<syscheck>` section; do not replace your entire `ossec.conf` with the example. Restart the agent after a configuration change.

The monitored path used in the lab was `/root/fim-test`. Run the helper with one action at a time:

```bash
sudo ./scripts/fim-demo.sh create
sudo ./scripts/fim-demo.sh modify
sudo ./scripts/fim-demo.sh delete
```

Then review **Endpoint security → File Integrity Monitoring → Events** and inspect `syscheck.event`, `syscheck.path`, `rule.id`, and `rule.level`. The script only operates on the single test file `/root/fim-test/test.txt` (or the directory selected by `FIM_TEST_DIR`).

## Vulnerability Detection

Open **Threat intelligence → Vulnerability Detection** in the Wazuh dashboard. Review the severity cards and then open **Inventory** to inspect each finding, including its CVE, affected package, installed version, and CVSS data. The dashboard screenshot is a dated snapshot, not a guarantee that the same findings remain after package updates or a new scan.

## Evidence

See the `evidence/` directory and `docs/test-results.md` for the captured screenshots and observed rule identifiers. Screenshots are included as practical evidence; they should be reviewed for private information before any public upload.

## Limitations

- This is a small educational lab, not a production SOC deployment.
- Wazuh alerts are signals for analyst review, not automatic proof of compromise.
- Vulnerability counts depend on package inventory, feeds, scan timing, and software updates.
- No custom detection rules or machine-learning model are claimed in this repository; the recorded SSH and FIM events were matched by Wazuh's configured detection rules.

## Reproduction and safe-use note

Use an isolated VM network and test accounts. Keep the dashboard and manager restricted to trusted lab access. Never commit passwords, API keys, private keys, agent-auth keys, `.env` files, or unredacted production logs.

## References

- [Wazuh documentation](https://documentation.wazuh.com/)
- [Wazuh platform](https://wazuh.com/)
- [MITRE ATT&CK](https://attack.mitre.org/)
