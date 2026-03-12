
CREATE TABLE payment_transactions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),

  reservation_id uuid REFERENCES reservations(id) ON DELETE CASCADE,

  amount numeric NOT NULL,

  gateway text DEFAULT 'razorpay',

  gateway_transaction_id text,

  status text DEFAULT 'pending',

  created_at timestamptz DEFAULT now()
);