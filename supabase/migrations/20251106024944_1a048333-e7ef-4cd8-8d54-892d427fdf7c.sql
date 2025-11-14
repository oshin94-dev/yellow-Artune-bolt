-- Add onboarding_completed column to profiles table
ALTER TABLE public.profiles
ADD COLUMN onboarding_completed BOOLEAN DEFAULT FALSE;

-- Add index for better query performance
CREATE INDEX idx_profiles_onboarding ON public.profiles(id, onboarding_completed);