# SIEM-Based Security Monitoring and Threat Detection System

## 1. Introduction
The project focuses on implementing a Security Information and Event Management (SIEM) system using Wazuh to monitor endpoint activities and detect potential security threats.

## 2. Problem Statement
Organizations need centralized monitoring to identify suspicious activities, authentication failures, unauthorized file changes and software vulnerabilities.

## 3. Objectives
- Centralized security event monitoring.
- SSH authentication monitoring.
- File Integrity Monitoring.
- Software vulnerability detection.
- Security event analysis using Wazuh Dashboard.

## 4. Technologies Used
- Wazuh SIEM
- Kali Linux
- VMware
- Linux
- Wazuh Agent
- Wazuh Dashboard

## 5. System Architecture
The Linux endpoint runs the Wazuh agent, which forwards security events to the central Wazuh manager. The analyst reviews collected events through the Wazuh Dashboard.

## 6. Implementation
The project includes agent connectivity verification, SSH authentication monitoring, File Integrity Monitoring and vulnerability detection.

## 7. Results
The lab successfully demonstrated:
- SSH authentication event detection.
- File modification and deletion detection.
- Endpoint monitoring.
- Vulnerability inventory analysis.

## 8. Limitations
This is an educational lab environment and not a production SOC deployment. Alerts require analyst review.

## 9. Conclusion
The project demonstrates how Wazuh can provide centralized endpoint monitoring and security visibility through SIEM capabilities.
