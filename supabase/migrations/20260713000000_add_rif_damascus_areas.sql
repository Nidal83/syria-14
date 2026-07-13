-- ============================================================
-- Add new areas under Rif Dimashq / Rural Damascus governorate
-- HOW TO APPLY:
--   1. Open Supabase Studio → SQL Editor
--   2. Paste and run this entire file
--   3. Verify with: SELECT name_ar, name_en FROM public.areas WHERE governorate_id = 'a0000001-0000-0000-0000-000000000002' ORDER BY name_ar;
-- NOTE: الزبداني (Al-Zabadani) already exists as slug 'zabadani' (ID ...000000000010) — not re-inserted.
-- ============================================================

INSERT INTO public.areas (id, governorate_id, slug, name_ar, name_en)
VALUES
  ('b0020001-0000-0000-0000-000000000015', 'a0000001-0000-0000-0000-000000000002', 'airport-road', 'طريق المطار', 'Airport Road'),
  ('b0020001-0000-0000-0000-000000000016', 'a0000001-0000-0000-0000-000000000002', 'drousha', 'دروشا', 'Drousha'),
  ('b0020001-0000-0000-0000-000000000017', 'a0000001-0000-0000-0000-000000000002', 'khan-al-shih', 'خان الشيح', 'Khan al-Shih'),
  ('b0020001-0000-0000-0000-000000000018', 'a0000001-0000-0000-0000-000000000002', 'al-kiswah', 'الكسوة', 'Al-Kiswah')
ON CONFLICT (id) DO NOTHING;
