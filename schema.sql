-- Updated Data Model for 'Would' App (SQLite)
-- Added profiles table for anonymous LinkedIn data storage.

-- Profiles table: Stores anonymous LinkedIn data
-- Data is anonymized using hashed user_id (user_hash)
CREATE TABLE profiles (
    profile_id TEXT PRIMARY KEY,  -- UUID as TEXT
    user_hash TEXT NOT NULL,  -- SHA-256 hash of user_id for pseudonymization
    job_title TEXT,
    company TEXT,
    industry TEXT,
    location TEXT,  -- Store city or region for anonymity
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Index on user_hash for efficient lookups
CREATE INDEX idx_user_hash ON profiles(user_hash);

-- Note: Existing users and interactions tables assumed to exist elsewhere.
-- Profiles linked anonymously via user_hash.
-- For correlating users: Use user_hash to group or compare profiles without direct IDs.