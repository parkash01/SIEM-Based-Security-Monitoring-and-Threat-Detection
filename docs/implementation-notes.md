docs/implementation-notes.md
# Implementation Notes

## 1. Project Overview
This project implements a SIEM-based security monitoring and threat detection environment using Wazuh.

## 2. Tools and Technologies
- Wazuh SIEM
- Kali Linux
- Linux Terminal
- VMware Virtual Machine
- Wazuh Agent
- Wazuh Dashboard

## 3. Implemented Modules

### Agent Connectivity
Installed and configured the Wazuh agent on the Linux endpoint and verified its connectivity with the central Wazuh manager.

### SSH Authentication Monitoring
Monitored SSH authentication events, including failed login attempts and successful authentication.

### File Integrity Monitoring (FIM)
Configured monitoring for a dedicated test directory to detect file creation, modification and deletion.

### Vulnerability Detection
Used the Wazuh Vulnerability Detection dashboard to review software vulnerabilities and their severity levels.

## 4. Testing and Validation
- Verified Wazuh agent connectivity.
- Generated SSH authentication events.
- Tested file modification and deletion events.
- Reviewed vulnerability findings in the dashboard.

## 5. Conclusion
The project demonstrates centralized security monitoring, endpoint visibility, file integrity monitoring and vulnerability assessment using Wazuh.
