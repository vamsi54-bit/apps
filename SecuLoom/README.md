# SecuLoom

> **AI-Powered Security Assessment & Intelligence Platform**  
> Understand security. Connect findings. Build confidence.

SecuLoom is a planned security assessment and intelligence platform for **authorized targets only**. It orchestrates established security scanners, preserves their evidence, helps users understand and prioritize findings, tracks remediation, compares assessments over time, and generates professional reports.

**Project status:** Product scope, target architecture, and 90-day development roadmap are defined. Implementation, testing, and production capabilities must be verified as they are built. Features described as planned are not claims of existing functionality.

---

## Table of contents

1. [Project overview](#1-project-overview)
2. [Goals and engineering principles](#2-goals-and-engineering-principles)
3. [Final feature scope](#3-final-feature-scope)
4. [Technology stack](#4-technology-stack)
5. [System architecture](#5-system-architecture)
6. [Assessment lifecycle](#6-assessment-lifecycle)
7. [AI architecture and privacy](#7-ai-architecture-and-privacy)
8. [Database design](#8-database-design)
9. [Planned repository structure](#9-planned-repository-structure)
10. [Deployment architecture](#10-deployment-architecture)
11. [Security requirements](#11-security-requirements)
12. [90-day development roadmap](#12-90-day-development-roadmap)
13. [Milestones and acceptance gates](#13-milestones-and-acceptance-gates)
14. [Development setup](#14-development-setup)
15. [Configuration](#15-configuration)
16. [Testing and quality](#16-testing-and-quality)
17. [API and documentation](#17-api-and-documentation)
18. [Project deliverables](#18-project-deliverables)
19. [License](#19-license)

---

## 1. Project overview

Security scanners such as Nmap and Nuclei can produce technical output that is difficult for students, developers, small teams, and non-specialist stakeholders to interpret. A scan result on its own does not explain what changed, what should be fixed first, whether a remediation worked, or how to communicate the result to different audiences.

SecuLoom is designed as an orchestration, explanation, vulnerability-management, history, and reporting layer around established scanners. It does not attempt to replace their detection engines.

### Core capabilities

The planned platform will:

1. Manage users, workspaces, projects, and authorized assets.
2. Validate written authorization and exact permitted scope before assessments.
3. Run approved scanner jobs in restricted background workers.
4. Parse scanner output into structured findings while preserving original evidence.
5. Explain findings with evidence-grounded AI assistance.
6. Prioritize findings using transparent risk rules.
7. Compare findings across assessment cycles and replay assessment history.
8. Track remediation work and safely verify fixes.
9. Provide executive and technical reports.
10. Offer security learning explanations and configurable AI data-sharing controls.

### Intended users

- Students learning defensive security and vulnerability assessment.
- Developers who need actionable explanations of security findings.
- Small teams managing authorized assessments.
- Security analysts who need repeatable assessment and reporting workflows.

### Product boundary

SecuLoom is for authorized security assessment and defensive vulnerability management. It is not intended for unauthorized scanning, exploitation, persistence, credential theft, stealth, or evasion.

---

## 2. Goals and engineering principles

### Product goals

- Make technical scanner findings understandable and actionable.
- Keep verified scanner evidence, AI interpretation, and risk calculations distinct.
- Show how a system's findings change between assessments.
- Help users decide what to address first without hiding the reasoning.
- Make remediation progress and verification outcomes traceable.
- Support local and cloud AI providers through a common interface.
- Give users clear control over what data may be sent to cloud AI.
- Produce useful reports for both decision-makers and technical teams.
- Support a secure multi-user, multi-workspace architecture.

### Engineering principles

1. **Evidence first:** scanner output is the source of technical findings.
2. **AI assists; it does not invent:** AI cannot create vulnerabilities absent from source evidence or silently alter scanner severity.
3. **Authorization first:** no assessment starts without a valid authorization and scope check.
4. **Least privilege:** each service and worker receives only the permissions it needs.
5. **Traceability:** assessments, changes, AI activity, remediation, and important user actions are auditable.
6. **Privacy by design:** cloud AI sharing is off unless explicitly enabled by the user or workspace policy.
7. **Explainability:** risk priorities and AI conclusions must include their supporting reasons and evidence references.
8. **Incremental delivery:** implement, test, document, and integrate each module before expanding.
9. **Honest status:** documentation must distinguish planned, implemented, tested, and deployed functionality.

---

## 3. Final feature scope

The approved product scope contains the original platform capabilities plus the following eight differentiating features.

### 3.1 Core platform features

- Dashboard and security analytics.
- User authentication, workspaces, membership, and role-based access control.
- Project and asset management.
- Authorization records and permitted-scope validation.
- Controlled assessment orchestration.
- Nmap and Nuclei integrations through restricted workers.
- Finding normalization, evidence storage, deduplication, and lifecycle management.
- Vulnerability and remediation management.
- Notifications and audit logs.
- PDF report center.

### 3.2 Eight approved intelligence features

#### 1. Security History & Change Intelligence

Compares findings across assessment cycles and highlights meaningful changes.

Planned capabilities:
- Identify new, recurring, resolved, and changed findings.
- Compare finding status and risk snapshots between assessments.
- Preserve observation history so a finding's lifecycle can be reviewed.
- Summarize security posture changes without treating missing scan data as proof that a finding is fixed.

#### 2. Ask Your Security Report

Allows users to ask natural-language questions about a selected report or assessment.

Planned capabilities:
- Answer questions using only the selected report's available evidence and context.
- Reference relevant findings and report sections.
- State when the report does not contain enough information to answer.
- Keep report-specific context isolated from unrelated workspaces and users.

#### 3. Fix Verification Tracker

Tracks remediation tasks and records the outcome of a safe follow-up verification.

Planned capabilities:
- Assign findings to remediation tasks and owners.
- Track statuses, due dates, notes, and supporting references.
- Request a permitted recheck against the originally authorized scope.
- Record verification as confirmed, not confirmed, inconclusive, or not run.
- Keep the original finding and verification evidence available for audit.

#### 4. Smart Risk Prioritization

Helps users identify which findings deserve attention first.

Planned capabilities:
- Apply documented, explainable prioritization rules.
- Consider available severity, exposure context, asset importance, evidence quality, and remediation state.
- Explain why a finding is prioritized.
- Preserve historical risk snapshots to show changes over time.

Risk scores are decision-support indicators, not guarantees that a system is secure or insecure. The scoring model and its limitations must be documented.

#### 5. Two-Level Intelligence Reports

Generates two complementary report views from the same verified assessment data.

- **Executive report:** concise posture summary, major risks, trends, and recommended priorities for decision-makers.
- **Technical report:** finding details, affected assets, scanner evidence references, technical explanations, and remediation guidance.

Both reports must distinguish scanner evidence from AI-generated interpretation and must be traceable to the assessment data used to create them.

#### 6. Security Learning Mode

Explains the security concepts behind findings in a learning-oriented format.

Planned capabilities:
- Explain relevant terminology and concepts in plain language.
- Describe why a finding matters and what defensive practices address it.
- Provide beginner-friendly context without presenting unverified claims as facts.
- Ground explanations in the selected finding and cite its evidence where relevant.

#### 7. AI Privacy Control Center

Gives users visibility and control over local/cloud AI processing and data sharing.

Planned capabilities:
- Select an available local or cloud provider.
- Display what categories of assessment data may be sent to a provider.
- Require explicit enablement before cloud transmission.
- Redact secrets and unnecessary sensitive values before requests.
- Store provider settings and consent history for audit.
- Show provider/model metadata for generated analysis.

#### 8. Assessment Replay

Presents an assessment session and its cycles in a visual timeline.

Planned capabilities:
- Show cycle order, status, timestamps, and progress events.
- Display findings observed or changed during each cycle.
- Highlight failed, cancelled, timed-out, or incomplete cycles.
- Link timeline events to the relevant assessment and finding records.

### 3.3 Default continuous-assessment behaviour

The selected default configuration is:

| Setting | Default |
|---|---:|
| Maximum session duration | 15 minutes |
| Maximum assessment cycles | 5 |
| Final report | One consolidated PDF |

Scheduling rules:

- Run no more than five sequential cycles.
- Stop when the 15-minute session limit or five-cycle limit is reached, whichever occurs first.
- Do not allow overlapping uncontrolled cycles within a session.
- Generate one final consolidated report from all completed cycles.
- Clearly label incomplete, failed, cancelled, or timed-out cycles.
- Do not imply that an incomplete cycle produced a complete assessment.
- Custom duration and cycle limits may be introduced later; the values above are the planned defaults.

---

## 4. Technology stack

The selected target stack is:

| Layer | Technology | Responsibility |
|---|---|---|
| Frontend | React | Web application interface |
| Frontend language | TypeScript | Type safety and maintainability |
| Styling | Tailwind CSS | Responsive design system |
| Build tooling | Vite | Frontend development and builds |
| Backend | Python + FastAPI | Versioned APIs and application services |
| Database | PostgreSQL | Persistent relational data and history |
| ORM | SQLAlchemy | Database models and queries |
| Migrations | Alembic | Version-controlled schema changes |
| Background jobs | Celery | Asynchronous assessment and report tasks |
| Queue / broker | Redis | Job coordination and transient state |
| Network assessment | Nmap | Approved discovery and service assessment |
| Template checks | Nuclei | Approved, reviewed template-based checks |
| AI | Local and cloud model adapters | Evidence-grounded explanations and report Q&A |
| Local model interface | Ollama-compatible API | Local inference option |
| Live updates | WebSockets | Assessment progress and notifications |
| Charts | Recharts | Dashboard visualization |
| PDF generation | ReportLab | Executive and technical PDF reports |
| Containers | Docker | Reproducible services and worker isolation |
| CI | GitHub Actions | Automated checks and build validation |
| Testing | Pytest and frontend test tooling | Automated verification |

Technology versions and hosting providers will be selected and pinned during implementation after compatibility, security, and deployment testing. This is the target stack, not a claim that every component is already integrated.

---

## 5. System architecture

### 5.1 High-level architecture

```text
                         USERS
                           |
                           v
              React + TypeScript + Tailwind
        Dashboard | Assessments | Findings | Replay
          AI Analyst | Learning | Reports | Settings
                           |
                    HTTPS / REST / WebSockets
                           |
                           v
                    FastAPI Backend
       Authentication | APIs | Permissions | Validation
                           |
                           v
                 Core Application Services
       +-------------------+--------------------+
       |                   |                    |
       v                   v                    v
 Assessment           Finding & Risk        AI Provider
 Orchestrator         Intelligence          Manager
       |                   |                    |
       v                   v                    v
 Scanner Service     History & Replay      Local / Cloud AI
       |              Remediation          Redaction / Consent
       |                   |                    |
       +-------------------+--------------------+
                           |
               +-----------+-----------+
               |                       |
               v                       v
         PostgreSQL                Redis + Celery
      Records and history         Background jobs
               |                       |
               |                       v
               |              Restricted Assessment Worker
               |              Authorization recheck
               |              Nmap / Nuclei adapters
               |              Parsing and validation
               |                       |
               +-----------------------+
                           |
                           v
                    Report Generator
              Executive PDF / Technical PDF
                           |
                           v
                 SecuLoom Dashboard & Reports
```

### 5.2 Core application services

| Service | Responsibility |
|---|---|
| Auth Service | Registration, login, sessions, and roles |
| Workspace Service | Workspace membership and data boundaries |
| Asset Service | Projects, assets, tags, and ownership metadata |
| Authorization Service | Permission, scope, and expiry validation |
| Assessment Service | Session lifecycle, cycle scheduling, and cancellation |
| Scanner Service | Scanner adapters, execution policies, and parsing coordination |
| Finding Service | Finding normalization, evidence, deduplication, and status |
| History Service | Assessment comparison, observations, and replay events |
| Risk Service | Explainable risk calculations and snapshots |
| Remediation Service | Fix tasks and verification workflow |
| AI Service | Local/cloud provider abstraction and evidence-grounded analysis |
| Privacy Service | Consent, redaction, provider selection, and data-sharing audit |
| Learning Service | Security concept explanations tied to findings |
| Report Service | Executive and technical report generation |
| Notification Service | Alerts and activity updates |
| Audit Service | Traceable records of important user and system actions |

### 5.3 Service boundary

The public-facing API must never execute scanner processes directly. It validates the request, confirms authorization, creates an assessment job, and queues it. A restricted worker rechecks authorization and scope when the job starts, performs only the approved operation, and returns structured results.

### 5.4 Data-flow boundaries

- Raw scanner output is stored as evidence with controlled access.
- Normalized findings reference their source assessment and evidence.
- AI explanations are stored separately from scanner findings.
- Risk scores are calculated by documented application logic, not assigned by an AI model.
- Report Q&A is scoped to the selected report and the user's permissions.
- Cloud AI requests pass through the privacy controls and redaction layer.
- History and replay are built from recorded assessment events and finding observations.

---

## 6. Assessment lifecycle

### 6.1 Planned assessment workflow

1. The user signs in and selects a workspace and project.
2. The user registers an asset and records its authorized assessment scope.
3. The application validates authorization evidence, scope, expiry, user permissions, and scan policy.
4. The user selects an approved assessment profile.
5. The API creates an assessment session and queues its work.
6. A restricted worker rechecks authorization and scope before execution.
7. The worker runs the approved scanner operation within configured time and resource limits.
8. Raw output is retained in controlled storage.
9. Parsers validate and normalize scanner output.
10. Findings and evidence are associated with the relevant assets and cycle.
11. History services record finding observations and assessment events.
12. The risk engine calculates explainable priorities and stores a risk snapshot.
13. If enabled, the AI service explains supported findings under the configured privacy policy.
14. The dashboard, history view, and Assessment Replay display the results.
15. The report service generates the consolidated PDF after the session ends.
16. Users can create remediation tasks and request a separately authorized verification assessment.

### 6.2 Session and cycle states

A session and its individual cycles should have explicit, validated state transitions. A planned cycle lifecycle may include:

```text
PENDING -> QUEUED -> RUNNING -> PARSING -> COMPLETED
                  |       |         |
                  +-------+---------+----> FAILED / CANCELLED / TIMED_OUT
```

The final state model will be enforced in the backend. Failed or incomplete cycles remain visible in history and must not be silently treated as successful.

### 6.3 Continuous-assessment safeguards

- Enforce the 15-minute session limit and five-cycle maximum on the server.
- Run cycles sequentially by default; prevent overlapping uncontrolled cycles.
- Check authorization at submission and again inside the worker.
- Support cancellation and safe termination.
- Apply per-cycle timeouts and resource limits.
- Produce one consolidated PDF from completed cycles, with incomplete cycles clearly identified.

---

## 7. AI architecture and privacy

### 7.1 Provider abstraction

Application services use a common provider interface rather than depending directly on one model vendor.

```text
                    AI Provider Manager
                            |
                 +----------+----------+
                 |                     |
                 v                     v
           Local Provider         Cloud Provider
        Ollama-compatible API     Configured API adapter
                 |                     |
                 v                     v
            Local Model          Hosted Model
                 |                     |
                 +----------+----------+
                            |
                            v
                  Validated AI Response
```

### 7.2 Planned AI use cases

- Plain-language explanations of verified findings.
- Potential impact summaries with uncertainty clearly stated.
- Remediation guidance linked to the relevant finding.
- Natural-language questions about a selected security report.
- Security Learning Mode explanations.
- Assessment summaries for executive and technical reports.

### 7.3 Evidence-grounded response requirements

AI responses should include, where applicable:

- Finding or report identifiers.
- Plain-language summary.
- Technical explanation.
- Potential impact and uncertainty notes.
- Remediation suggestions.
- Source evidence references.
- Provider and model metadata.

AI must not invent scanner evidence, create new findings, or silently change scanner severity. If the supplied evidence does not support an answer, the system should say that it cannot determine the answer from the available report.

### 7.4 AI Privacy Control Center

The privacy center is the control point for AI data processing.

- Local AI is available as a privacy-oriented processing option when configured.
- Cloud AI transmission requires explicit enablement and clear disclosure.
- Users can review the provider/model selection and data categories involved.
- Secrets, tokens, and unnecessary sensitive values must be redacted before a request.
- Consent and configuration changes are recorded for audit.
- Provider failures and fallback behaviour must be visible; a fallback must not silently change the data-sharing policy.

### 7.5 Prompt and data isolation

- Treat scanner output, report text, and external content as untrusted data.
- Do not allow content inside scan results to override system instructions.
- Send only the minimum report or finding context required for a request.
- Enforce workspace and report permissions before retrieving AI context.
- Validate model output against a defined schema before storing or displaying it.

---

## 8. Database design

PostgreSQL is the planned relational database. SQLAlchemy models and Alembic migrations will be introduced incrementally. The following is a logical starting design; exact columns, constraints, indexes, and relationships will be finalized during implementation.

### 8.1 Identity and workspace tables

| Table | Purpose |
|---|---|
| `users` | User identity and account status |
| `workspaces` | Workspace ownership and metadata |
| `workspace_members` | User membership and role assignments |
| `refresh_tokens` | Hashed refresh-token lifecycle |

### 8.2 Projects, assets, and authorization

| Table | Purpose |
|---|---|
| `projects` | Projects within workspaces |
| `assets` | Authorized target inventory |
| `asset_tags` | Asset organization and filtering |
| `authorizations` | Approver, evidence reference, permitted scope, and expiry |

### 8.3 Assessment sessions and scanner execution

| Table | Purpose |
|---|---|
| `assessment_sessions` | Overall assessment configuration, limits, and lifecycle |
| `assessment_cycles` | Individual sequential cycle records and outcomes |
| `scans` | Assessment/scanner association and status records where needed by the implementation model |
| `scan_assets` | Assets included in an assessment |
| `scanner_runs` | Scanner-specific execution metadata and output references |
| `scan_events` | Progress, lifecycle, and replay events |

### 8.4 Findings, evidence, and history

| Table | Purpose |
|---|---|
| `findings` | Normalized finding identity and current state |
| `finding_evidence` | References to original scanner evidence |
| `finding_observations` | Records when a finding was observed in a cycle |
| `finding_status_history` | Finding status transitions over time |
| `risk_snapshots` | Historical risk and prioritization results |

### 8.5 Remediation and verification

| Table | Purpose |
|---|---|
| `remediation_tasks` | Assigned fixes, owners, due dates, and status |
| `verification_runs` | Safe recheck outcomes and evidence references |

### 8.6 AI, privacy, and learning

| Table | Purpose |
|---|---|
| `ai_analyses` | Evidence-grounded explanations and metadata |
| `ai_provider_configs` | Workspace or user provider configuration |
| `ai_consent_records` | Data-sharing permission and consent history |

### 8.7 Reports, notifications, and audit

| Table | Purpose |
|---|---|
| `reports` | Generated executive and technical PDFs |
| `report_sections` | Report content and section metadata |
| `notifications` | User-facing alerts and read status |
| `audit_logs` | Important user and system actions |

### Database standards

- UUID primary keys where appropriate.
- Foreign-key constraints and deliberate deletion behaviour.
- Indexes for frequently queried fields and timeline lookups.
- UTC timestamps.
- Workspace-level data isolation enforced in application queries and tests.
- Explicit retention and deletion rules for reports and raw evidence.
- Migration-controlled schema changes.
- Raw scanner evidence stored separately from AI interpretations.
- Secrets stored in a secrets manager, not as readable database values.
- Consent history and security-relevant state changes remain auditable.

---

## 9. Planned repository structure

The following is the target monorepo layout. Create directories as their modules are implemented rather than generating empty folders for every future feature on day one.

```text
seculoom/
├── frontend/
│   ├── public/
│   └── src/
│       ├── app/
│       │   ├── router/
│       │   ├── providers/
│       │   └── layouts/
│       ├── assets/
│       ├── components/
│       │   ├── ui/
│       │   ├── charts/
│       │   ├── tables/
│       │   └── common/
│       ├── features/
│       │   ├── auth/
│       │   ├── dashboard/
│       │   ├── workspaces/
│       │   ├── projects/
│       │   ├── assets/
│       │   ├── assessments/
│       │   ├── findings/
│       │   ├── history/
│       │   ├── replay/
│       │   ├── risk/
│       │   ├── remediation/
│       │   ├── ai-analyst/
│       │   ├── learning/
│       │   ├── privacy/
│       │   ├── reports/
│       │   ├── notifications/
│       │   └── settings/
│       ├── hooks/
│       ├── services/
│       ├── store/
│       ├── types/
│       └── utils/
│
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   ├── core/
│   │   ├── api/v1/endpoints/
│   │   ├── models/
│   │   ├── schemas/
│   │   ├── repositories/
│   │   ├── services/
│   │   │   ├── auth/
│   │   │   ├── workspace/
│   │   │   ├── asset/
│   │   │   ├── authorization/
│   │   │   ├── assessment/
│   │   │   ├── finding/
│   │   │   ├── history/
│   │   │   ├── risk/
│   │   │   ├── remediation/
│   │   │   ├── ai/
│   │   │   ├── privacy/
│   │   │   ├── learning/
│   │   │   ├── report/
│   │   │   ├── notification/
│   │   │   └── audit/
│   │   ├── scanners/
│   │   │   ├── base.py
│   │   │   ├── nmap/
│   │   │   └── nuclei/
│   │   ├── ai/
│   │   │   ├── base.py
│   │   │   ├── manager.py
│   │   │   └── providers/
│   │   ├── workers/
│   │   ├── websocket/
│   │   └── utils/
│   ├── migrations/
│   ├── tests/
│   ├── pyproject.toml
│   └── Dockerfile
│
├── infrastructure/
│   ├── docker/
│   ├── deployment/
│   ├── monitoring/
│   └── security/
├── docs/
│   ├── architecture/
│   ├── database/
│   ├── api/
│   ├── development/
│   └── deployment/
├── scripts/
├── .github/workflows/
├── .env.example
├── .gitignore
├── docker-compose.yml
└── README.md
```

---

## 10. Deployment architecture

SecuLoom is intended to support online deployment, with scanner execution kept separate from the public-facing API.

| Component | Deployment requirement |
|---|---|
| React frontend | Public HTTPS hosting |
| FastAPI backend | HTTPS application hosting |
| PostgreSQL | Private managed database or secured private service |
| Redis | Private managed service or secured private service |
| Assessment worker | Isolated, restricted compute |
| Object storage | Private storage for PDFs and evidence references |
| Local AI | Private inference host when enabled |
| Cloud AI | External provider accessed only through backend privacy controls |

### Environments

- **Development:** local development and automated tests.
- **Staging:** pre-production integration and deployment verification.
- **Production:** user-facing service with production security controls.

### Deployment requirements

- TLS/HTTPS for network communication.
- Managed secrets and separate credentials per environment.
- Private database and Redis connectivity.
- Restricted worker network egress to approved destinations only.
- Persistent, access-controlled evidence and report storage.
- Backups and recovery testing.
- Application logs, health checks, and monitoring.
- CPU, memory, process, and execution-time limits for workers.
- CI checks before deployment.

Cloud providers will be selected after evaluating cost, worker networking, background-job support, storage, and local-model hosting. Hosting suitability and pricing must be verified during implementation.

---

## 11. Security requirements

**Authorization is mandatory.** Only systems owned by the operator or covered by explicit written permission may be assessed.

### Authorization and scope controls

- Require explicit authorization before every assessment.
- Store who approved the assessment, the permitted scope, evidence reference, and expiry.
- Validate every requested target against the approved scope.
- Recheck authorization when a queued job begins inside the worker.
- Reject out-of-scope destinations and expired authorization.
- Record scan requests, approvals, rejections, and relevant changes in the audit log.
- Fail closed if authorization or scope validation cannot be completed.

### Scanner isolation

- Run scanners only in restricted workers, never inside public API workers.
- Use fixed, reviewed scanner configurations and approved templates.
- Apply timeouts, concurrency limits, and resource limits.
- Restrict worker network egress to approved destinations.
- Prevent access to cloud metadata endpoints and unrelated internal infrastructure.
- Validate arguments and avoid unsafe shell execution.
- Store scanner output with controlled access.
- Do not add automatic exploitation or intrusive attack functionality.

### Application security

- Hash passwords with a suitable password-hashing algorithm.
- Protect sessions and refresh tokens.
- Enforce role-based access control and workspace-level data authorization.
- Rate-limit sensitive endpoints.
- Validate inputs and outputs.
- Protect API keys and secrets.
- Configure CORS and cookies securely.
- Log security-relevant events without recording secrets.
- Test tenant isolation and authorization boundaries.

### AI security and privacy

- Treat scanner output and external content as untrusted data.
- Prevent prompt injection from changing AI system instructions.
- Keep verified evidence separate from AI explanations.
- Validate AI responses against a schema.
- Do not send unnecessary sensitive information to cloud providers.
- Require explicit cloud AI sharing permission.
- Keep consent changes auditable.

---

## 12. 90-day development roadmap

The roadmap below is the approved implementation sequence. The day numbers represent planned development days, not completed work or guaranteed calendar dates. Each phase should pass its tests and acceptance checks before the next phase is treated as complete.

### Phase 1 — Foundation (Days 1–7)

| Day | Work |
|---:|---|
| 1 | Define project scope and development environment |
| 2 | Verify Python, Node.js, Git, and Docker |
| 3 | Create Git repository and initial folder structure |
| 4 | Create the FastAPI backend foundation |
| 5 | Add configuration, environment variables, and logging |
| 6 | Add health endpoints and backend tests |
| 7 | Create the React frontend and connect it to FastAPI |

**Result:** Working frontend and backend foundation.

### Phase 2 — Frontend and dashboard foundation (Days 8–14)

| Day | Work |
|---:|---|
| 8 | Install and configure Tailwind CSS |
| 9 | Build sidebar and application layout |
| 10 | Create reusable UI components |
| 11 | Create the main application routes |
| 12 | Build dashboard structure |
| 13 | Build reusable tables, filters, and charts |
| 14 | Review responsive design and accessibility |

**Result:** Professional application interface and main navigation.

### Phase 3 — Database and models (Days 15–21)

| Day | Work |
|---:|---|
| 15 | Configure PostgreSQL |
| 16 | Integrate SQLAlchemy and Alembic |
| 17 | Create user and workspace models |
| 18 | Create project, asset, and authorization models |
| 19 | Create assessment session and cycle models |
| 20 | Create finding, evidence, and remediation models |
| 21 | Create AI, report, history, privacy, and audit models |

**Result:** Initial database architecture and migrations.

### Phase 4 — Authentication and permissions (Days 22–28)

| Day | Work |
|---:|---|
| 22 | Implement registration and login |
| 23 | Add secure password storage and session handling |
| 24 | Implement logout, token lifecycle, and rate limits |
| 25 | Implement workspace management |
| 26 | Add role-based access control |
| 27 | Enforce workspace data isolation |
| 28 | Test authentication and permission boundaries |

**Result:** Secure multi-user foundation.

### Phase 5 — Assets and authorization (Days 29–35)

| Day | Work |
|---:|---|
| 29 | Implement project management APIs |
| 30 | Implement asset management APIs |
| 31 | Build authorization record management |
| 32 | Implement exact approved-scope validation |
| 33 | Enforce authorization expiry |
| 34 | Build authorization management interface |
| 35 | Test permissions, scope validation, and expiry |

**Result:** Assets and their authorized scopes can be managed safely.

### Phase 6 — Assessment orchestration (Days 36–42)

| Day | Work |
|---:|---|
| 36 | Define assessment session and cycle lifecycle |
| 37 | Configure Redis and Celery |
| 38 | Implement assessment session creation |
| 39 | Implement sequential cycle scheduling and duration limits |
| 40 | Add progress tracking and cancellation |
| 41 | Add restricted assessment worker configuration |
| 42 | Test authorization, timing, cancellation, and failure handling |

**Result:** Foundation for the default 15-minute, maximum-five-cycle assessment.

### Phase 7 — Scanner integration (Days 43–50)

| Day | Work |
|---:|---|
| 43 | Design the scanner adapter interface |
| 44 | Implement constrained Nmap integration |
| 45 | Parse and validate Nmap results |
| 46 | Test the Nmap parser with synthetic fixtures |
| 47 | Define the safe Nuclei template policy |
| 48 | Implement constrained Nuclei integration |
| 49 | Parse and validate Nuclei results |
| 50 | Integrate adapters and run controlled tests |

**Result:** Scanner integration with structured, validated results.

### Phase 8 — Finding intelligence and history (Days 51–57)

| Day | Work |
|---:|---|
| 51 | Normalize findings and evidence references |
| 52 | Implement duplicate detection and correlation |
| 53 | Build finding management APIs |
| 54 | Build the findings interface |
| 55 | Implement Security History & Change Intelligence |
| 56 | Implement the Assessment Replay timeline |
| 57 | Test historical comparisons and finding observations |

**Result:** SecuLoom can show how findings change across assessment cycles.

### Phase 9 — AI engine and learning features (Days 58–66)

| Day | Work |
|---:|---|
| 58 | Design the AI provider architecture |
| 59 | Integrate a local AI provider |
| 60 | Integrate a cloud AI provider behind configuration controls |
| 61 | Build AI Privacy Control Center and data redaction |
| 62 | Create evidence-grounded AI prompts and context boundaries |
| 63 | Implement and validate AI finding explanations |
| 64 | Build Ask Your Security Report |
| 65 | Build Security Learning Mode |
| 66 | Test privacy, accuracy, permissions, and AI input isolation |

**Result:** AI analyst with privacy controls, report Q&A, and learning support.

### Phase 10 — Risk, remediation, and reports (Days 67–75)

| Day | Work |
|---:|---|
| 67 | Design explainable risk calculations and document limitations |
| 68 | Implement Smart Risk Prioritization |
| 69 | Build risk history and analytics |
| 70 | Implement Fix Verification Tracker data and workflow |
| 71 | Build remediation management interface |
| 72 | Implement safe, authorized verification workflow |
| 73 | Create executive PDF report |
| 74 | Create technical PDF report |
| 75 | Integrate consolidated reports with assessment history |

**Result:** Risk intelligence, remediation tracking, verification, and two-level PDF reporting.

### Phase 11 — Notifications and integration (Days 76–83)

| Day | Work |
|---:|---|
| 76 | Implement in-app notifications |
| 77 | Add important finding alerts |
| 78 | Add scheduled report generation with authorization and permission checks |
| 79 | Complete settings and assessment profile interface |
| 80 | Build the audit-log interface |
| 81 | Connect dashboard pages to real APIs |
| 82 | Run end-to-end integration tests |
| 83 | Perform security and operational review |

**Result:** Connected application with notifications, settings, and audit visibility.

### Phase 12 — Deployment and release (Days 84–90)

| Day | Work |
|---:|---|
| 84 | Create production Docker configuration |
| 85 | Configure CI pipeline and automated tests |
| 86 | Select hosting and deployment providers |
| 87 | Deploy the staging environment |
| 88 | Test staging, permissions, backups, and recovery |
| 89 | Complete documentation and final README |
| 90 | Perform final review and prepare release candidate |

**Result:** Tested staging deployment, completed documentation, and a release candidate.

---

## 13. Milestones and acceptance gates

| Target day | Milestone | Expected result |
|---:|---|---|
| 14 | Interface ready | Main pages and frontend foundation |
| 28 | Identity ready | Authentication and workspace isolation |
| 42 | Assessment engine ready | Controlled assessment scheduling and worker foundation |
| 50 | Scanner integration ready | Structured Nmap and Nuclei results from controlled tests |
| 57 | Historical intelligence ready | Finding comparison and Assessment Replay |
| 66 | AI engine ready | Local/cloud AI, privacy controls, report Q&A, and learning features |
| 75 | Reporting ready | Risk, remediation, verification, and executive/technical PDFs |
| 90 | Release candidate | Tested application, staging deployment, and documentation |

### Definition of a completed feature

A feature is not complete merely because its page renders or its API returns a response. It must:

1. Have a clear purpose and documented behaviour.
2. Be integrated with the intended application flow.
3. Pass relevant automated tests.
4. Handle important failure and permission cases.
5. Pass a security review appropriate to the feature.
6. Have updated documentation.
7. Have a meaningful Git commit.

---

## 14. Development setup

The repository is currently at the architecture/planning stage. The commands below describe the intended setup workflow; exact dependency installation commands should be confirmed after the initial project files and dependency versions are committed.

### Prerequisites

- Windows, Linux, or macOS development environment.
- Git.
- Python (version to be pinned in the backend project configuration).
- Node.js and npm (version to be pinned for the frontend).
- VS Code or another suitable editor.
- Docker and Docker Compose.
- PostgreSQL client tools for troubleshooting.

### Initial setup workflow

1. Clone the repository:

   ```bash
   git clone <repository-url>
   cd seculoom
   ```

2. Create and activate a Python virtual environment for the backend:

   **Windows PowerShell**
   ```powershell
   cd backend
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1
   ```

   **Linux / macOS**
   ```bash
   cd backend
   python -m venv .venv
   source .venv/bin/activate
   ```

3. Install backend dependencies after `pyproject.toml` has been created and populated with pinned dependencies. The selected dependency manager and exact command will be documented in that file.
4. Install frontend dependencies after the frontend scaffold exists:

   ```bash
   cd ../frontend
   npm install
   ```

5. Copy `.env.example` to a local `.env` file and fill in local development values. Never commit the `.env` file.
6. Start local PostgreSQL and Redis services using the development Docker Compose configuration once it has been added.
7. Apply Alembic migrations after the initial database models and migration configuration exist.
8. Start the FastAPI backend and React development server using the scripts defined by their respective project configurations.
9. Run backend and frontend tests before opening a pull request.

> **Important:** This section is a planned setup guide, not a guarantee that the repository already contains all referenced files, scripts, or services. Exact run commands will be added and tested during Phase 1.

---

## 15. Configuration

A `.env.example` file will document required configuration without containing real secrets. Illustrative keys:

```dotenv
APP_ENV=development
APP_NAME=SecuLoom
API_V1_PREFIX=/api/v1

DATABASE_URL=
REDIS_URL=

SECRET_KEY=
ACCESS_TOKEN_EXPIRE_MINUTES=

AI_DEFAULT_PROVIDER=local
AI_LOCAL_BASE_URL=
AI_LOCAL_MODEL=
AI_CLOUD_ENABLED=false
AI_CLOUD_API_KEY=
AI_CLOUD_MODEL=

OBJECT_STORAGE_ENDPOINT=
OBJECT_STORAGE_BUCKET=

FRONTEND_ORIGIN=
```

These are placeholders, not a ready-to-run production configuration. The final names and validation rules will be established with the application settings module.

### Configuration rules

- Never commit `.env` files containing secrets.
- Never put cloud AI keys in frontend code.
- Keep cloud AI disabled until the user explicitly enables the relevant data-sharing option.
- Use separate secrets for development, staging, and production.
- Validate required settings at application startup.
- Use the hosting platform's secret manager for deployed environments.
- Apply credential rotation and access controls where available.

---

## 16. Testing and quality

### Backend testing

- Unit tests for services, risk calculations, and parsers.
- API tests for authentication, authorization, and workspace isolation.
- Database integration and migration tests.
- Scanner adapter tests using safe synthetic fixtures.
- Assessment scheduler, timeout, cancellation, and worker lifecycle tests.
- AI response schema, evidence grounding, and privacy-policy tests.
- Report generation and report-permission tests.
- History comparison and verification workflow tests.

### Frontend testing

- Component and page tests.
- Routing and permission-aware navigation tests.
- Form validation tests.
- API integration tests.
- Assessment timeline and replay tests.
- Responsive layout and accessibility checks.

### Security testing

- Authorization bypass and out-of-scope target checks.
- Workspace and report isolation tests.
- Input validation and unsafe command construction checks.
- Secret leakage and redaction checks.
- Worker isolation and network egress checks.
- Rate-limit and session lifecycle tests.
- AI prompt-injection and untrusted-content tests.
- Dependency vulnerability checks.

### Quality gates

Before moving a feature to complete:

- Relevant automated tests pass.
- Permission and failure cases are tested.
- Security implications are reviewed.
- Evidence and AI interpretation remain distinguishable.
- Documentation reflects the actual implementation.
- A meaningful Git commit is created.

---

## 17. API and documentation

The backend is planned to expose versioned API routes under `/api/v1`.

FastAPI's generated OpenAPI documentation will be used during development. Access to interactive API documentation in production can be restricted according to deployment policy.

Planned documentation areas:

- `docs/architecture/` — system diagrams and service responsibilities.
- `docs/database/` — schema, relationships, and migration notes.
- `docs/api/` — API contracts and examples.
- `docs/development/` — setup and contribution workflow.
- `docs/deployment/` — deployment, operations, and recovery procedures.

Update this README as implementation details become verified. Do not describe planned functionality as shipped functionality.

---

## 18. Project deliverables

The intended release candidate includes:

- React and FastAPI application.
- Authentication, workspaces, and role-based permissions.
- Project and authorized asset inventory.
- Authorization and exact-scope validation.
- Restricted background assessment architecture.
- Controlled Nmap and Nuclei integrations.
- Structured findings and preserved scanner evidence.
- Security History & Change Intelligence.
- Ask Your Security Report.
- Fix Verification Tracker.
- Smart Risk Prioritization.
- Executive and technical PDF reports.
- Security Learning Mode.
- AI Privacy Control Center.
- Assessment Replay.
- Notifications, audit logs, and dashboard analytics.
- Automated tests and CI pipeline.
- Staging deployment and operational documentation.
- Screenshots or demonstrations of verified application features.
- A README reflecting the actual delivered product.

### Project completion standard

The complete workflow must be tested: authorization, assessment scheduling, restricted scanning, result parsing, evidence storage, AI explanation under privacy controls, dashboard presentation, history comparison, remediation tracking, safe verification, and report export.

Any unsupported, untested, or unfinished capability must be clearly identified rather than presented as complete.

---

## 19. License

A license has not yet been selected. Choose and add an appropriate license before publicly distributing the project.

---

## Project principle

**Build it properly. Understand every component. Verify every feature. Document what actually works.**

SecuLoom is intended to become a complete, understandable, and responsibly operated security assessment and intelligence platform.