# Oryven 0.20 — Resident Agent

## Goal

Transform Oryven from an interactive desktop assistant into a governed resident agent that can remain active in the background, monitor approved conditions, execute approved work, and reach the user when intervention is required.

## Product principles

- Local-first computer control.
- Always-on while the machine is awake.
- Cloud control plane only for coordination, queued jobs, remote alerts, and device presence.
- Destructive or external side effects remain deny-by-default.
- Long-lived autonomy is granted through explicit scoped rules, never blanket hidden permission.
- Every autonomous action produces an audit event and evidence.
- Emergency stop must remain local and immediate.

## 0.20 milestones

### A. Cross-platform desktop worker

- Windows sidecar remains supported.
- macOS sidecar uses the same Python runtime without the .exe suffix.
- Tauri app gets a macOS build pipeline.
- Native OS adapters replace Windows-only UI automation progressively.
- Windows UIA -> macOS Accessibility API abstraction.

### B. Resident mode

- Start at login with explicit user opt-in.
- Keep backend alive while the desktop window is hidden.
- Periodic heartbeat and health state.
- Resume queued work after restart.
- Quiet hours and battery-aware execution.
- Do not prevent machine shutdown unless the user explicitly enables a keep-awake mode.

### C. Monitors and proactive triggers

Examples:
- A build or deploy fails.
- A monitored process crashes.
- A long-running mission finishes.
- A price/availability condition changes.
- A deadline is approaching.
- A Buno service reports a critical incident.

Each monitor contains:
- trigger
- allowed data sources
- allowed actions
- severity
- notification channel
- expiry
- audit trail

### D. Call the user

Provider abstraction:
- Twilio Programmable Voice first.
- Destination number stored as a protected secret / account setting.
- Call only on explicit rules such as "call me for critical alerts".
- Message generated from a bounded incident summary.
- Rate limiting and duplicate suppression.
- No arbitrary model-initiated calls without a matching authorization rule.

Example:

Mission: deploy Flow Commerce
Rule: if production deployment fails twice -> call João
Call: "Oryven: o deploy do Flow Commerce falhou duas vezes. Abri o diagnóstico e pausei novas tentativas."

### E. Cloud control plane

Responsibilities:
- device presence / heartbeat
- queued commands
- monitor events
- notification dispatch
- phone-call dispatch
- encrypted metadata needed for coordination

Not responsibilities:
- unrestricted access to local files
- storing local credentials
- bypassing desktop permissions

When the desktop is offline, cloud tasks stay queued. Local computer actions only resume after the paired device reconnects.

## 0.21+

- Companion mobile app.
- Approve/deny an Oryven action from the phone.
- Push-to-talk and live conversation.
- Remote mission status.
- Optional camera / notification context with explicit permissions.

## macOS

Initial target:
- build and launch on macOS
- local backend sidecar
- tray/menu bar
- browser/files/terminal skills
- Accessibility permission onboarding

Later:
- full macOS Accessibility adapter
- Apple Speech / local dictation
- screen understanding
- signed/notarized universal distribution
