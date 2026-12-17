-- ITOMS v1.1: ticket accountability and requester context.
-- Safe for existing installations; existing ticket records remain valid.
ALTER TABLE tickets
  ADD COLUMN requester_name VARCHAR(150) NULL AFTER requester_id,
  ADD COLUMN requester_department VARCHAR(120) NULL AFTER requester_name,
  ADD COLUMN requester_location VARCHAR(150) NULL AFTER requester_department,
  ADD COLUMN estimated_completion_at DATETIME NULL AFTER resolution_notes,
  ADD COLUMN work_report TEXT NULL AFTER estimated_completion_at;
