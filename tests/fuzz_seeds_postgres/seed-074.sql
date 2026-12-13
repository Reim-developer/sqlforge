SELECT id, sum(id) FROM accounts GROUP BY CUBE (id), ();
