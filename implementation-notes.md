# Implementation Notes

## Lab components

- Central Wazuh manager and dashboard hosted in a virtual lab.
- Kali Linux endpoint enrolled as agent `Kali-Linux`.
- Agent-manager communication configured over TCP port 1514 in the example configuration.
- Dashboard modules used: Threat Hunting / Events, File Integrity Monitoring, and Vulnerability Detection.

## Authentication monitoring

The SSH event records were reviewed in Wazuh Threat Hunting. The invalid-user event showed decoder `sshd` and rule `5710` (level 5). A successful authentication event showed rule `5715` (level 3). The dashboard's MITRE ATT&CK fields were visible for the failed-authentication record.

## File Integrity Monitoring

The agent configuration monitored `/root/fim-test` with `check_all="yes"` and `realtime="yes"`. A controlled file modification generated rule `550` (level 7). A controlled deletion generated decoder `syscheck_deleted` and rule `553` (level 7). The event details included the monitored path and integrity metadata.

## Vulnerability detection

The dashboard displayed four findings in the captured snapshot: two High and two Medium. No Critical, Low, or Pending Evaluation findings were shown in that snapshot. The exact CVEs and affected package versions should be captured from the Inventory tab before treating the vulnerability review as complete.

## Configuration hygiene

The configuration file in this repository is an example only. It uses a placeholder manager address and must be merged into the installed agent configuration carefully. Never copy a full configuration over a working installation without a backup.
