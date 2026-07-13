-- ============================================================
-- CLEAN SLATE — delete all test data, keep Nidal's admin account
-- HOW TO APPLY:
--   1. Backup first: Supabase Dashboard → Database → Backups
--   2. Open Supabase Studio → SQL Editor
--   3. Run SECTION A first, verify the output shows Nidal's row
--   4. If correct, run SECTION B (the destructive part)
--   5. Run SECTION C to create Talal's account
-- ============================================================

-- ============================================================
-- SECTION A — Verify Nidal's account (run this first, read-only)
-- ============================================================
SELECT id, email, created_at
FROM auth.users
WHERE email = 'nidaldarwishe@gmail.com';


-- ============================================================
-- SECTION B — Delete all test data (DESTRUCTIVE — read section A first)
-- ============================================================

-- Transactional tables first (no dependents below them)
DELETE FROM public.bookings;
DELETE FROM public.notifications;
DELETE FROM public.inquiries;
DELETE FROM public.favorites;
DELETE FROM public.contact_messages;

-- Content tables (cascade clears property_images automatically)
DELETE FROM public.property_images;
DELETE FROM public.properties;
DELETE FROM public.offices;
DELETE FROM public.office_applications;

-- Auth: delete every user except Nidal.
-- This cascades automatically to:
--   profiles, user_roles (both have ON DELETE CASCADE from auth.users)
DELETE FROM auth.users
WHERE email != 'nidaldarwishe@gmail.com';

-- Verify: should show exactly ONE row (Nidal)
SELECT id, email FROM auth.users;
SELECT id, email, role FROM public.profiles;
SELECT user_id, role FROM public.user_roles;


-- ============================================================
-- SECTION C — Create Talal's account
-- Replace REPLACE_WITH_PASSWORD below with Talal's actual password.
-- The handle_new_user trigger will auto-create his profile + user_roles row.
-- ============================================================

INSERT INTO auth.users (
  id,
  aud,
  role,
  email,
  encrypted_password,
  email_confirmed_at,
  raw_app_meta_data,
  raw_user_meta_data,
  created_at,
  updated_at
)
SELECT
  gen_random_uuid(),
  'authenticated',
  'authenticated',
  'talal.omran87@gmail.com',
  crypt('Tala@2026', gen_salt('bf')),
  now(),
  '{"provider":"email","providers":["email"]}'::jsonb,
  '{"name":"Talal"}'::jsonb,
  now(),
  now()
WHERE NOT EXISTS (
  SELECT 1 FROM auth.users WHERE email = 'talal.omran87@gmail.com'
);

-- Verify Talal was created and his profile is set
SELECT id, email FROM auth.users WHERE email = 'talal.omran87@gmail.com';
SELECT id, name, email, role FROM public.profiles WHERE email = 'talal.omran87@gmail.com';
