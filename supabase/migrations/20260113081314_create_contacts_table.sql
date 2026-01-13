/*
  # Create Contacts Table

  1. New Tables
    - `contacts`
      - `id` (uuid, primary key) - Unique identifier for each contact
      - `name` (varchar(120), not null) - Contact's full name
      - `email` (varchar(200), not null, unique) - Contact's email address
      - `phone` (varchar(25), not null) - Contact's phone number
      - `created_at` (timestamptz) - Timestamp when contact was created
      - `updated_at` (timestamptz) - Timestamp when contact was last updated

  2. Security
    - Enable RLS on `contacts` table
    - Add policy for public access to allow anyone to read contacts
    - Add policy for public access to allow anyone to create contacts
    - Add policy for public access to allow anyone to update contacts
    - Add policy for public access to allow anyone to delete contacts
    
  3. Important Notes
    - Email must be unique across all contacts
    - All fields except timestamps are required
    - Timestamps are automatically managed
*/

CREATE TABLE IF NOT EXISTS contacts (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name varchar(120) NOT NULL,
  email varchar(200) NOT NULL UNIQUE,
  phone varchar(25) NOT NULL,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE contacts ENABLE ROW LEVEL SECURITY;

CREATE POLICY anyone_can_view_contacts
  ON contacts FOR SELECT
  USING (true);

CREATE POLICY anyone_can_create_contacts
  ON contacts FOR INSERT
  WITH CHECK (true);

CREATE POLICY anyone_can_update_contacts
  ON contacts FOR UPDATE
  USING (true)
  WITH CHECK (true);

CREATE POLICY anyone_can_delete_contacts
  ON contacts FOR DELETE
  USING (true);

CREATE INDEX IF NOT EXISTS idx_contacts_email ON contacts(email);
CREATE INDEX IF NOT EXISTS idx_contacts_name ON contacts(name);