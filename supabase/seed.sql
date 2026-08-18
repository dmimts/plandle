-- Seed data for testing
-- Insert a default share code
INSERT INTO share_codes (code, label, is_active)
VALUES ('SP-DEMO-1234', 'Standard Freigabe', true)
ON CONFLICT (code) DO NOTHING;

-- Insert app settings
INSERT INTO app_settings (key, value)
VALUES ('active_share_code', 'SP-DEMO-1234')
ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value;

-- Fictional lessons for a sample week (adjust week_key as needed)
INSERT INTO lessons (week_key, day, subject, teacher, room, start_time, end_time, color, notes)
VALUES
  ('2024-W42', 0, 'Mathematik', NULL, 'Beispielraum 1', '08:00', '09:30', '#0058be', 'Kapitel 4 mitbringen'),
  ('2024-W42', 0, 'Physik', NULL, 'Beispielraum 2', '10:00', '11:30', '#00a472', 'Schutzbrille erforderlich'),
  ('2024-W42', 1, 'Informatik', NULL, 'Beispielraum 3', '08:00', '09:30', '#7c3aed', 'Laptop mitbringen'),
  ('2024-W42', 1, 'Deutsch', NULL, 'Beispielraum 4', '11:00', '12:30', '#ea580c', NULL),
  ('2024-W42', 2, 'Englisch', NULL, 'Beispielraum 5', '09:00', '10:30', '#0891b2', NULL),
  ('2024-W42', 3, 'Geschichte', NULL, 'Beispielraum 6', '13:00', '14:30', '#4338ca', NULL),
  ('2024-W42', 4, 'Sport', NULL, 'Beispielraum 7', '08:00', '09:30', '#db2777', NULL)
ON CONFLICT DO NOTHING;
