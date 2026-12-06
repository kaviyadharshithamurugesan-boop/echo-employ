# Cloud Deployment Guide — ONCE UPON A TIME

This guide covers deploying **Once Upon a Time** to production using:
- **Frontend:** Vercel (`frontend/`)
- **Backend:** Render (`backend/`)
- **Database & Vector Search:** Supabase PostgreSQL + `pgvector`
- **Auth & Storage:** Supabase Auth / JWT & Supabase Storage
- **AI Service:** Google Gemini API (server-side only)

---

## 1. Security Checklist (Required Before Deploying)
- Never commit `.env` files to GitHub (`.gitignore` excludes `.env`).
- Never expose `GEMINI_API_KEY`, `SUPABASE_DB_URL`, or Supabase `service_role` keys in `frontend/` code or `VITE_*` variables.
- Store all secrets exclusively in Render / Vercel dashboard environment settings.
- Use HTTPS (`https://`) for both `PUBLIC_FRONTEND_URL` and `PUBLIC_BACKEND_URL`.

---

## 2. Step 1 — Provision Supabase (PostgreSQL + pgvector)
1. Create a new project in [Supabase](https://supabase.com/).
2. Open **SQL Editor** and run [`backend/supabase_schema.sql`](backend/supabase_schema.sql) (or simply allow FastAPI to run `CREATE EXTENSION IF NOT EXISTS vector;` automatically on startup).
3. Go to **Project Settings → Database → Connection string (URI)** and copy either:
   - **Direct connection (port 5432)**: `postgresql://postgres:[PASSWORD]@db.[PROJECT-REF].supabase.co:5432/postgres`
   - **Transaction Pooler / PgBouncer (port 6543)**: `postgresql://postgres.[PROJECT-REF]:[PASSWORD]@aws-0-[REGION].pooler.supabase.com:6543/postgres`
4. *(Optional)* In Supabase **Storage**, create a private bucket named `organizational-documents` and copy your `SUPABASE_URL` and `SUPABASE_ANON_KEY`.

---

## 3. Step 2 — Deploy Backend to Render
1. Push this repository to **GitHub**.
2. In [Render](https://render.com/), choose **New → Blueprint** (or **Web Service**) pointing to your GitHub repo (`render.yaml` is pre-configured):
   - **Root Directory:** `backend`
   - **Build Command:** `pip install -r requirements.txt`
   - **Start Command:** `uvicorn app.main:app --host 0.0.0.0 --port $PORT`
3. Set these **Environment Variables** in Render:
   - `ENVIRONMENT=production`
   - `SECRET_KEY=<generate-64-char-random-hex>`
   - `SUPABASE_DB_URL=<your-supabase-postgresql-uri>`
   - `GEMINI_API_KEY=<your-gemini-api-key>` *(optional; falls back to local extractive RAG if omitted)*
   - `EMBEDDING_DIM=768` *(if `GEMINI_API_KEY` is set; otherwise `256`)*
   - `CORS_ORIGINS=https://<your-vercel-domain>.vercel.app`
   - `PUBLIC_FRONTEND_URL=https://<your-vercel-domain>.vercel.app`
   - `PUBLIC_BACKEND_URL=https://<your-render-service>.onrender.com`
4. Deploy and verify `GET https://<your-render-service>.onrender.com/api/health` returns `"database": "supabase-postgresql+pgvector"` and `"pgvector_enabled": true`.

---

## 4. Step 3 — Deploy Frontend to Vercel
1. In [Vercel](https://vercel.com/), import your GitHub repository and set **Root Directory** to `frontend`.
2. Framework Preset: **Vite** (`npm run build`, output directory `dist`).
3. Set Environment Variable in Vercel:
   - `VITE_API_URL=https://<your-render-service>.onrender.com`
4. Update `frontend/vercel.json` rewrite destination if you also use `/api/*` edge rewrites.
5. Deploy and open `https://<your-vercel-domain>.vercel.app/app/live-demo` to verify live cloud status.
