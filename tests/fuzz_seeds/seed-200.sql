INSERT INTO kv (k, v) VALUES ('d', '5') ON CONFLICT (k) WHERE v IS NOT NULL DO UPDATE SET v = excluded.v WHERE kv.v <> excluded.v;
