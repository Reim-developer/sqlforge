SELECT position('a' IN owner), overlay(owner PLACING 'X' FROM 2 FOR 1) FROM accounts;
