-- Enable Row Level Security on every application table.
--
-- Why: on Supabase, tables in the `public` schema are exposed through the
-- auto-generated Data API (PostgREST) to the `anon` and `authenticated`
-- roles. PulseHR never uses that API — all access goes through the Next.js
-- server with Prisma, connected as the table owner. Enabling RLS with *no*
-- policies denies every row to those API roles, while the owner role that
-- Prisma uses is unaffected (RLS is not FORCEd, so owners bypass it).
-- On plain PostgreSQL this is harmless and changes nothing for the app.

ALTER TABLE "departments"                  ENABLE ROW LEVEL SECURITY;
ALTER TABLE "users"                        ENABLE ROW LEVEL SECURITY;
ALTER TABLE "attendance_sessions"          ENABLE ROW LEVEL SECURITY;
ALTER TABLE "attendance_regularizations"   ENABLE ROW LEVEL SECURITY;
ALTER TABLE "payroll_periods"              ENABLE ROW LEVEL SECURITY;
ALTER TABLE "payroll_attendance_snapshots" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "audit_logs"                   ENABLE ROW LEVEL SECURITY;
ALTER TABLE "auth_sessions"                ENABLE ROW LEVEL SECURITY;
ALTER TABLE "_prisma_migrations"           ENABLE ROW LEVEL SECURITY;
