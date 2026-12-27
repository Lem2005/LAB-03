DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'analista') THEN
    CREATE ROLE analista NOLOGIN;
  END IF;
END $$;

CREATE OR REPLACE VIEW v_analitica_clientes AS
SELECT ciudad,
       CASE
         WHEN edad IS NULL THEN 'Sin dato'
         WHEN edad < 18 THEN 'Menor de 18'
         WHEN edad BETWEEN 18 AND 29 THEN '18-29'
         WHEN edad BETWEEN 30 AND 44 THEN '30-44'
         WHEN edad BETWEEN 45 AND 59 THEN '45-59'
         ELSE '60 o más'
       END AS rango_edad
FROM clientes;

GRANT USAGE ON SCHEMA public TO analista;
GRANT SELECT ON v_analitica_clientes TO analista;

SELECT grantee, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE grantee = 'analista';

SET ROLE analista;
SELECT * FROM v_analitica_clientes;
-- Debe fallar: analista no tiene acceso a la tabla
SELECT * FROM clientes;
RESET ROLE;
