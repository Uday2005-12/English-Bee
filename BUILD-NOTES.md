ENGLISH BEE — FOUNDATION POLISH UPDATE

This update preserves the working local-server setup and existing study content.

Fixes:
- Corrected the startup error help address to match the PowerShell server (127.0.0.1:8765).
- Fixed the personal-notes edit flow so the notes list refreshes after saving.
- Added initials fallback for unavailable remote poet portraits instead of leaving an empty portrait area.

Validation performed:
- Parsed all three JSON data files successfully.
- Checked JavaScript syntax with Node.js successfully.

Still requires real-device testing:
- IndexedDB persistence in the user's browser.
- Service-worker offline behavior after the first successful online/local load.
- Android PWA installation and portrait image availability offline.

Important:
- Poet portraits are currently remote image URLs. They may not display without internet unless downloaded and bundled locally.
- This is a foundation build; it does not yet contain the complete syllabus-level study library.
\n\n## Phase 5 — Postcolonial Literature\n- Added all six official course units for course 8221157.\n- Each unit includes explanatory sections and developed NU-style questions/answers.\n- Added standalone POSTCOLONIAL-LITERATURE-PHASE-5.md.\n- Updated service-worker cache to english-bee-v7-postcolonial-phase5.\n- Configured local server to listen on all interfaces (port 8765) while opening localhost on the PC; Windows Firewall private-network rule may still be required.\n\n\n## Phase 5 — Postcolonial Literature\n- Added all six official course units for course 8221157.\n- Each unit includes explanatory sections and developed NU-style questions/answers.\n- Added standalone POSTCOLONIAL-LITERATURE-PHASE-5.md.\n- Updated service-worker cache to english-bee-v7-postcolonial-phase5.\n- Configured local server to listen on all interfaces (port 8765) while opening localhost on the PC; Windows Firewall private-network rule may still be required.\n