-- listing functions:

SELECT *
FROM information_schema.routines
WHERE routine_type = 'FUNCTION'
AND routine_schema = 'sql_invoicing';

