
CREATE TABLE visits (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),

  lead_id uuid REFERENCES leads(id) ON DELETE CASCADE,

  property_id uuid REFERENCES properties(id) ON DELETE SET NULL,

  scheduled_at timestamptz NOT NULL,

  status text DEFAULT 'scheduled',

  outcome text,

  notes text,

  created_at timestamptz DEFAULT now(),

  updated_at timestamptz DEFAULT now()
);