# Test Results

## 1. Introduction
This document describes the testing and validation performed in the Wazuh-based SIEM Security Monitoring project.

## 2. Test Cases

| Test Case | Expected Result | Observed Result |
|---|---|---|
| Wazuh Agent Connectivity | Agent should be active | Successful |
| Failed SSH Login | Failed login alert generated | Successful |
| Successful SSH Login | Authentication event detected | Successful |
| File Modification | Modification event generated | Successful |
| File Deletion | Deletion event generated | Successful |
| Vulnerability Detection | Vulnerabilities displayed | Successful |

## 3. Observed Security Events

- Rule ID 5710: Failed SSH authentication.
- Rule ID 5715: Successful SSH authentication.
- Rule ID 550: File modification.
- Rule ID 553: File deletion.

## 4. Vulnerability Detection Results

The observed dashboard snapshot showed:
- Critical: 0
- High: 2
- Medium: 2
- Low: 0
- Pending: 0

These results represent the recorded lab snapshot and may change after rescanning or software updates.

## 5. Conclusion

The testing confirmed that Wazuh successfully collected endpoint events and provided visibility into authentication activity, file integrity changes and software vulnerabilities.
