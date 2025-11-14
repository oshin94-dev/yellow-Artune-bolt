-- Add contract modality fields to profiles table
ALTER TABLE profiles
ADD COLUMN IF NOT EXISTS is_recurrent_available BOOLEAN DEFAULT false,
ADD COLUMN IF NOT EXISTS accepted_recurrent_terms BOOLEAN DEFAULT false,
ADD COLUMN IF NOT EXISTS is_fixed_contract_available BOOLEAN DEFAULT false,
ADD COLUMN IF NOT EXISTS accepted_fixed_terms BOOLEAN DEFAULT false,
ADD COLUMN IF NOT EXISTS terms_acceptance_timestamp TIMESTAMPTZ;

-- Create enum for manual request types
CREATE TYPE manual_request_type AS ENUM ('recurrent', 'fixed');

-- Create manual_requests table
CREATE TABLE IF NOT EXISTS manual_requests (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    client_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
    artist_id UUID REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
    request_type manual_request_type NOT NULL,
    message TEXT,
    status TEXT DEFAULT 'pending',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS on manual_requests
ALTER TABLE manual_requests ENABLE ROW LEVEL SECURITY;

-- Policy: Users can create their own requests
CREATE POLICY "Users can create manual requests"
ON manual_requests
FOR INSERT
TO authenticated
WITH CHECK (auth.uid() = client_id);

-- Policy: Clients can view their own requests
CREATE POLICY "Clients can view their own requests"
ON manual_requests
FOR SELECT
TO authenticated
USING (auth.uid() = client_id);

-- Policy: Artists can view requests made to them
CREATE POLICY "Artists can view requests to them"
ON manual_requests
FOR SELECT
TO authenticated
USING (
  EXISTS (
    SELECT 1 FROM profiles
    WHERE profiles.id = manual_requests.artist_id
    AND profiles.id = auth.uid()
  )
);

-- Policy: Admins can view all requests
CREATE POLICY "Admins can view all manual requests"
ON manual_requests
FOR SELECT
TO authenticated
USING (has_role(auth.uid(), 'admin'));

-- Add trigger for updated_at
CREATE TRIGGER update_manual_requests_updated_at
BEFORE UPDATE ON manual_requests
FOR EACH ROW
EXECUTE FUNCTION handle_updated_at();