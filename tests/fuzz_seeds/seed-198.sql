INSERT INTO kv (k, v) VALUES ('b', '3') ON CONFLICT (k) DO UPDATE SET v = excluded.v;
