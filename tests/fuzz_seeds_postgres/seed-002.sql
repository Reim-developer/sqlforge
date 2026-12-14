INSERT INTO accounts (id, owner) VALUES (1, 'x') ON CONFLICT (id) DO UPDATE SET owner = EXCLUDED.owner WHERE accounts.balance > 0;
