# ICM Pilot, Phase A: Preflight and Inventory (JTB 5400)

Date: 2026-12-13. Pilot workflow (confirmed): research to report. Plan: 27 steps approved by Juan Dec 12, 2026. Guide: `~/workspace/playbooks/icm-execution-layer-pilot-guide.md` (on ABE's VM).

## Step 2: Machine check (verified 2026-12-13, gadget channel)

- Device: omarchy-l540032gb-00 (JTB 5400, Dell Latitude 5400), gadget homelink-6d1760, online.
- Health: ok. Disk 923.4 GB free of 1,022 GB. Memory 25,556 MB available of 31,896 MB. Temperature 25.0 C. Load 0.12 / 0.21 / 0.12. Uptime 257,423 s (about 3 days).
- Services listening (127.0.0.1): OpenMausBot 8799 (node), FreeLLMAPI 3001 (node), Kokoro speech wrapper 8880 (uvicorn).
- SSH route also verified: the custom.openmausbot-jtb connector (SSH omarchy-l5400) listed tools and created a task successfully.

## Step 3: Where each actor reads and writes (verified from the machine)

- JTB-MausBot (COS), chief, bot id c1d8bb62-581c-4a06-8952-692042205843, Codex gpt-6.2-sol:
  - Bot workspace: ~/.openmausbot/workspaces/c1d8bb62-581c-4a06-8952-692042205843/ (currently memory only: MEMORY.md, memory/jtb-5400.md, memory/acolyte-intern.md, memory/abe.md, memory/log/)
  - Task workspaces: ~/.openmausbot/task-workspaces/c1d8bb62-581c-4a06-8952-692042205843/<task-id>/
- JTB Acolyte Intern, bot id 240a7667-3bcb-4405-9f39-90e7baf586f8, FreeLLMAPI auto:
  - Chat-only by its own profile: no files, no tools. Workspace ~/.openmausbot/workspaces/240a7667-3bcb-4405-9f39-90e7baf586f8/ holds memory only. It returns drafts in chat to the chief.
  - Pilot consequence: the Intern's write lane is chat drafts handed to the chief, who files them. It cannot write stage folders directly.
- Pi (terminal bench): config ~/.pi/agent/, provider freellmapi at http://127.0.0.1:3001/v1, models auto and auto:pi-free. Works in whatever directory it is launched from.
- OpenCode (terminal bench): config ~/.config/opencode/ (opencode.json, its own AGENTS.md present there). Works in whatever directory it is launched from.
- Home layout: ~/Projects (freellmapi, Presentatons), ~/Work (knowledge-base, localpress, OmaMetaMuse, rea, playwright-browser), ~/SecondBrain (PARA vault: 1-Projects, 2-Areas, 3-Resources, 4-Archives, raw, wiki, graph, SCHEMA.md, AGENTS.md). Downloads is not used for work.

## Step 4: Pilot folder location (decision)

~/Projects/icm-pilot-research/

Rationale: ~/Projects is the machine's project area, outside Downloads, outside the Second Brain vault (per the plan's hard rule), and reachable by every actor: the chief through its tools, Pi and OpenCode by launching in the folder. Git initialized 2026-12-13 (git 2.56.1).

## Step 5: Baseline task

- Sent to the chief the current way (a normal OpenMausBot task, no folder structure): task 527a1fa4-3903-44b6-94a3-fba0d9be91e0, "OMARCHY | JTB 5400: ICM Baseline Research | 2026-12-13", send_id icm-baseline-20261213-002, sent 2026-12-13 about 08:10 ET.
- Question: documented instruction-file size limits and loading rules for Claude Code, OpenAI Codex, Gemini CLI, and OpenCode, from official vendor documentation, one section per tool, a source link per claim, and a flagged-unverified section.
- Scoring: the guide's 20-point quality checklist, applied by ABE when the report lands. Report and score filed under baseline/ in the pilot folder and committed.
