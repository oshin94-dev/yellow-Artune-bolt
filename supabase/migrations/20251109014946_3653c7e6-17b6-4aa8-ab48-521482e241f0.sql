-- Add more status options for manual requests
ALTER TABLE manual_requests 
DROP CONSTRAINT IF EXISTS manual_requests_status_check;

ALTER TABLE manual_requests 
ADD CONSTRAINT manual_requests_status_check 
CHECK (status IN ('pending', 'approved', 'rejected', 'completed', 'in_progress'));

-- Update default status
ALTER TABLE manual_requests 
ALTER COLUMN status SET DEFAULT 'pending';

-- Add index for better query performance
CREATE INDEX IF NOT EXISTS idx_manual_requests_status ON manual_requests(status);
CREATE INDEX IF NOT EXISTS idx_manual_requests_created_at ON manual_requests(created_at DESC);