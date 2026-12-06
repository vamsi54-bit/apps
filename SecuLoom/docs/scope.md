# SecuLoom: Project Scope

Status: planning. Everything below is intended scope, not working features.

## Purpose
An orchestration, explanation, history, and reporting layer around Nmap and Nuclei
for AUTHORIZED targets only. It does not replace their detection engines.

## In scope
Core platform: dashboard, auth + workspaces + RBAC, projects and assets,
authorization records and scope validation, assessment orchestration,
Nmap/Nuclei via restricted workers, finding normalization and evidence,
remediation management, notifications, audit logs, PDF reports.

Eight intelligence features:
1. Security History & Change Intelligence
2. Ask Your Security Report
3. Fix Verification Tracker
4. Smart Risk Prioritization
5. Two-Level (Executive/Technical) Reports
6. Security Learning Mode
7. AI Privacy Control Center
8. Assessment Replay

## Out of scope
Unauthorized scanning, exploitation, persistence, credential theft, stealth,
evasion, replacing scanner engines, and presenting planned features as shipped.

## Defaults
- Max session: 15 minutes
- Max cycles: 5, sequential, never overlapping
- Output: one consolidated PDF
- Incomplete, failed, or timed-out cycles are clearly labeled

## Principles
1. Evidence first: scanner output is truth; AI explains, never invents or re-scores.
2. Authorization first: scope checked at submission and again in the worker; fail closed.
3. Worker isolation: the public API never runs scanners.
4. Privacy: cloud AI off by default; explicit, audited consent; secrets redacted.

## Safe testing rule
Only scan targets I own or have written permission to test: localhost,
my own Docker containers, and intentionally vulnerable apps I run locally.

## Proposed versions (confirm on Days 4 and 7)
Python 3.12, pip + venv, Node LTS, npm, Ollama for local AI.