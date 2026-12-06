# ONCE UPON A TIME — *Something Memorable from the Past*

An enterprise AI-powered **Organizational Memory & Knowledge Management Platform** combining a polished Glean-inspired enterprise SaaS web & workspace experience with proactive **Forgotten Knowledge Discovery**.

---

## Key Features

### Public Website (12 Complete Pages)
- **Homepage (`/`)**: Hero (*"Every Organization Has a Story. Never Forget It."*), interactive multi-tab product preview, organizational memory intro, Enterprise Search, AI Assistant, Knowledge Graph, Forgotten Knowledge Discovery showcase, Industry Use Cases, Capabilities Grid, Representative Testimonials, Statistics, Final CTA, and Ruled Multi-Column Footer.
- **Platform (`/platform`)**, **Enterprise Search (`/enterprise-search`)**, **AI Assistant (`/ai-assistant`)**, **Knowledge Hub (`/knowledge-hub`)**, **Forgotten Knowledge (`/forgotten-knowledge`)**, **Knowledge Graph (`/knowledge-graph`)**, **Customers & Use Cases (`/customers`)**, **Resources (`/resources`)**, **About (`/about`)**, **Authentication (`/auth`)**, and **Demo Request (`/demo`)**.

### Authenticated Enterprise Workspace (`/app/*`)
1. **Overview (`/app/overview`)**: KPI cards, Forgotten Knowledge Alerts, Recent Uploads, Recent Activity, Suggested Knowledge, Recent Conversations.
2. **AI Assistant (`/app/assistant`)**: Grounded RAG chat with source citations, follow-up suggestions, file attachment picker, conversation history, and strict insufficient-evidence refusal.
3. **Enterprise Search (`/app/search`)**: Hybrid (Semantic Vector + TF-IDF Keyword) search with department/type filters, highlighted excerpts, full previews, and search history.
4. **Knowledge Library (`/app/library`)**: Curated knowledge units, tags, categories, and saved memory bookmarks.
5. **Document Center (`/app/documents`)**: Drag-and-drop upload for PDF (`pypdf`), DOCX (`python-docx`), and TXT/MD files; chunking, embedding, preview, replace, and delete.
6. **Knowledge Graph (`/app/graph`)**: Interactive NetworkX graph connecting Documents, Projects, Employees, Teams, Decisions, Issues, Solutions, and Events with zoom & node filters.
7. **Forgotten Knowledge (`/app/forgotten`)**: Signature discovery feed (*"Something from the past may help you today."*) comparing active issues against older records with similarity scores, relevance explanations, source previews, Save, Useful, and Dismiss actions.
8. **Decisions & History (`/app/decisions`)**: Chronological organizational decision ledger.
9. **Projects (`/app/projects`)**: Per-project workspaces with AI summary, documents, discussions, decisions, issues, solutions, and historical links.
10. **Analytics (`/app/analytics`)**: Search activity, coverage by department/type, discovery breakdown, and AI telemetry.
11. **Integrations (`/app/integrations`)**: Configurable enterprise connectors (Google Drive, Confluence, Slack, GitHub, Jira, Zoom Transcripts, Notion, SharePoint, Salesforce).
12. **Settings (`/app/settings`)**: Profile, notification preferences, organization tenant settings, RBAC team roles (`admin`, `editor`, `member`, `viewer`), AI config, and security status.

---

## Project Structure

```text
once-upon-a-time/
├── backend/
│   ├── app/
│   │   ├── main.py                  # FastAPI routes & lifecycle
│   │   ├── config.py                # Environment configuration (.env)
│   │   ├── database.py              # SQLAlchemy engine & session
│   │   ├── models.py                # Relational + vector chunk models
│   │   ├── schemas.py               # Pydantic validation schemas
│   │   ├── security.py              # PBKDF2 hashing, JWT, RBAC & ACL checks
│   │   ├── seed.py                  # Synthetic Meridian Enterprise demo dataset
│   │   └── services/
│   │       ├── ingestion.py         # PDF/DOCX/TXT extraction, cleaning, chunking
│   │       ├── ai_engine.py         # Hybrid search & grounded RAG (Gemini + offline)
│   │       ├── knowledge_graph.py   # NetworkX organizational graph builder
│   │       └── forgotten_engine.py  # Proactive historical connection scanner
│   ├── .env.example
│   └── requirements.txt
├── frontend/
│   ├── public/favicon.svg
│   ├── src/
│   │   ├── api/client.ts
│   │   ├── context/AuthContext.tsx
│   │   ├── components/              # BrandMark, PublicHeader, PublicFooter, AppShell, etc.
│   │   └── pages/
│   │       ├── public/              # 12 Public Website pages
│   │       └── app/                 # 12 Authenticated Workspace pages
│   ├── vercel.json
│   └── package.json
├── render.yaml
└── README.md
```

---

## Setup & Local Execution

### 1. Backend Setup (FastAPI + Python)
```bash
cd backend
python -m venv .venv
# Windows:
.venv\Scripts\activate
# macOS/Linux:
# source .venv/bin/activate

pip install -r requirements.txt
copy .env.example .env   # Optional: add GEMINI_API_KEY in .env
uvicorn app.main:app --reload --port 8000
```
- The backend automatically initializes SQLite (`once_upon_a_time.db`) and seeds the synthetic **Meridian Enterprise (Demo Org)** dataset on first startup.
- **Connect Supabase PostgreSQL + pgvector**:
  1. In your Supabase Dashboard, go to **Project Settings -> Database -> Connection string (URI)** (either Direct Connection port `5432` or Transaction Pooler port `6543`).
  2. Copy `backend/.env.example` to `backend/.env` and set:
     ```env
     SUPABASE_DB_URL=postgresql://postgres:[YOUR-PASSWORD]@db.[YOUR-PROJECT-REF].supabase.co:5432/postgres
     ```
  3. Start FastAPI (`uvicorn app.main:app --reload --port 8000`). On startup, it automatically runs `CREATE EXTENSION IF NOT EXISTS vector`, creates all tables with the `pgvector` `VECTOR(256)` (or `768`) column, creates the HNSW cosine index (`ix_document_chunks_embedding_hnsw`), and seeds the synthetic demo corpus.
- To enable Gemini LLM generation & 768-dim embeddings, set `GEMINI_API_KEY=...` (and `EMBEDDING_DIM=768`) in `backend/.env` (never expose API keys in frontend code). When omitted, the backend runs its deterministic grounded extractive RAG + hybrid semantic vector engine with zero fabrication.

### 2. Frontend Setup (React + TypeScript + Vite)
```bash
cd frontend
npm install
npm run dev
```
Open `http://localhost:5173` in your browser. Vite proxies `/api/*` requests directly to `http://127.0.0.1:8000`.

---

## Live Demonstration Guide

1. Click **Sign In** (or visit `/auth`) and click **"Use Admin Demo (Elena Vance)"** (`demo@onceuponatime.ai` / `MemoryDemo2026!`) or **"Use Engineer Demo (Marcus Chen)"**.
2. Notice the **Overview** dashboard displays **3 sample projects**, **12 interconnected documents**, and active **Forgotten Knowledge** alerts.
3. Open **Forgotten Knowledge** (`/app/forgotten`) to see how **Project Horizon's** active December billing database timeout incident automatically matched **Project Aurora's** 6-month-old **Postmortem #42 (PgBouncer Transaction Pooling fix)**.
4. Go to **Documents** (`/app/documents`) and upload a new `.txt`, `.pdf`, or `.docx` report to watch real-time chunk indexing and automatic Forgotten Knowledge scanning.
5. Open **AI Assistant** (`/app/assistant`) and ask a question about PostgreSQL timeouts (grounded answer with source citations) vs. an unrelated off-topic question (strict insufficient-evidence refusal).
6. Explore **Knowledge Graph** (`/app/graph`) to inspect relationships across all 8 entity types.

---

## Cloud Deployment (Vercel + Render)

- **Backend (Render)**: Connect this repository to Render using `render.yaml` (`rootDir: backend`, `uvicorn app.main:app --host 0.0.0.0 --port $PORT`). Configure `SECRET_KEY`, `DATABASE_URL` (PostgreSQL), and optional `GEMINI_API_KEY` in Render environment variables.
- **Frontend (Vercel)**: Deploy `frontend/` to Vercel (`npm run build`, output `dist/`). Update `frontend/vercel.json` destination URL (or `VITE_API_URL`) to point to your deployed Render backend URL.
