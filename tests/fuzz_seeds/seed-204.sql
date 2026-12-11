UPDATE OR ABORT people SET score = score * 2, full_name = upper(full_name) RETURNING *;
