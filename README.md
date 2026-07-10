# Struktursen - Kognitiv Krycka för Spektrumet

En lokal, offline-first produktivitetsapp för soloentreprenörer med ADHD, autism och andra former av neurodiversitet.

## Core Philosophy

"Du är inte bruten. Du är bara på fel savann."

Struktursen är baserad på Strutsmetoden - en metodologi som ser spektrumet som ett annorlunda operativsystem, inte ett defekt. Appen hjälper dig att:

- **Externalisera** ditt minne (tavla, idéparkeringen, patterns)
- **Strukturera** din fokus (sprints, WIP-limit, DoD)
- **Förhandla** med dig själv (Voss-inspirerade taktiker)
- **Bryta ned** överbelastad uppgifter (cognitive scaffolding)
- **Förstå** dina mönster (questionnaire + pattern detection)
- **Samarbeta** med andra (multi-user projects, optional)

**MVP Focus:** Kanban mode for task-based work
**Future:** Bullet Journal mode for creative/research projects, Timeline view for dependencies

## Architecture

**Offline-first, local-only:**
- All data lives on your device (SQLite)
- Phi-3 LLM runs locally (2.5GB)
- Works perfectly without internet
- Zero external dependencies
- User owns 100% of their data

**Optional cloud features (post-launch):**
- Plugin system for user-controlled integrations
- WhatsApp/Telegram (if user wants)
- Google Calendar (if user wants)
- Obsidian export (if user wants)
- User provides their own API keys

## Personas

The app personalizes to three core neurodivergent profiles:

### Leo (The Creative Volcano)
- Idea explosions, starts 1000 projects, finishes 0
- Needs: WIP-limit, external brakes, dopamine feedback
- Driven by: Deadlines, community, clear goals

### Saga (The Perfectionist)
- Detail-oriented, drains from ambiguity, over-delivers until crash
- Needs: Definition of Done, observations log, clear structure
- Driven by: Clarity, mastery, completion

### Mika (The Juggler)
- Juggling work + family + life chaos
- Needs: Flexible modes, acceptance, low-pressure
- Driven by: Acceptance, flexibility, family

## MVP Timeline

**Vecka 1-2:** Core MVP (Tavla, DoD, Sprints, Energy, Phi-3)
**Vecka 3-5:** Multi-project + Intelligence (Questionnaire, Task Decomposition, Memory)
**Vecka 6-7:** Collaboration (Multi-user, Structured Chat)
**Vecka 8-9:** Messaging (WhatsApp/Telegram routing)
**Vecka 10:** Polish + Launch Prep
**Vecka 11:** LAUNCH

## Tech Stack

- **Frontend:** React + Tauri (Desktop)
- **Backend:** Node.js (Local)
- **LLM:** Phi-3 (2.5GB, runs locally via Ollama)
- **Database:** SQLite (local file)
- **Orchestration:** Local cron jobs
- **Repository:** All code on GitHub (public)

## Key Features

### Core (Vecka 1-2)
- ✅ Kanban Tavla with WIP-limit
- ✅ Tasks with Definition of Done
- ✅ Weekly Sprints (auto-create new)
- ✅ Energy System (Röd/Gul/Grön day)
- ✅ Idéparkeringen (Backlog)
- ✅ Phi-3 Chatbot (Struktursen)
- ✅ Dark mode + Accessibility

### Intelligence (Vecka 3-5)
- ✅ Multi-project support
- ✅ Task Decomposition Engine
- ✅ Questionnaire System (One question/day)
- ✅ Weekly Summaries (auto-generated)
- ✅ Pattern Memory (learns what you forget)
- ✅ Prompting Templates (optimal Phi-3 input)
- ✅ Auto-thread splitting

### Collaboration (Vecka 6-7)
- ✅ Multi-user Projects
- ✅ Invite via email
- ✅ Shared Kanban + Chat
- ✅ Struktursen as Facilitator
- ✅ Permissions (owner/editor/viewer)

### Messaging (Vecka 8-9)
- ✅ WhatsApp routing
- ✅ Telegram routing
- ✅ Message sync across channels
- ✅ Struktursen via @mention

## Getting Started (For Development)

```bash
git clone https://github.com/trasherfan-collab/Strutsmetoden-.git
cd Strutsmetoden-

# Frontend setup
npm install
npm run dev

# Will need Ollama + Phi-3 running locally
# See docs/SETUP.md for detailed instructions
```

## Data Privacy

- **All data stored locally** on your machine
- **No cloud tracking** ever
- **No analytics** sent anywhere
- **No ads, no tracking pixels**
- **You own your data** 100%
- Optional cloud features require **your API keys**

## Documentation

- [ARCHITECTURE.md](./docs/ARCHITECTURE.md) - System design
- [SETUP.md](./docs/SETUP.md) - Installation guide
- [IMPLEMENTATION-GUIDE.md](./docs/IMPLEMENTATION-GUIDE.md) - Build instructions
- [API.md](./docs/API.md) - API reference
- [FILE-STRUCTURE.md](./docs/FILE-STRUCTURE.md) - Directory layout

## License

MIT - You can fork, modify, use freely

## Credits

Based on **Strutsmetoden** by Anders, a methodology for neurodivergent productivity.

Built with support from the spectrum community.

---

**Status:** Alpha development - Vecka 1-2 in progress
