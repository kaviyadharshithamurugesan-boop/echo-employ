-- Once Upon a Time — Supabase PostgreSQL + pgvector Schema
-- Note: FastAPI automatically runs `CREATE EXTENSION IF NOT EXISTS vector`, creates all tables,
-- creates the HNSW index, and seeds synthetic demo data on startup when SUPABASE_DB_URL is set.
-- You can also execute this script directly in the Supabase SQL Editor if desired.

CREATE EXTENSION IF NOT EXISTS vector;

-- Ensure HNSW cosine similarity index exists once document_chunks is created:
-- (Default EMBEDDING_DIM=256 for built-in offline vectors; use vector(768) if GEMINI_API_KEY is set)
CREATE INDEX IF NOT EXISTS ix_document_chunks_embedding_hnsw
    ON document_chunks USING hnsw (embedding vector_cosine_ops);
