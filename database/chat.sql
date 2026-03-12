
CREATE TABLE chat_messages (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),

  lead_id uuid REFERENCES leads(id) ON DELETE CASCADE,

  sender_id uuid REFERENCES auth.users(id),

  message text NOT NULL,

  created_at timestamptz DEFAULT now()
);