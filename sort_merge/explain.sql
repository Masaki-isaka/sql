-- =============================================
-- Sort Merge（Merge Join）実行計画取得
-- Nested Loop と Hash Join を無効化して Merge Join を強制
-- =============================================
\c blog_sample

SET enable_nestloop  = OFF;
SET enable_hashjoin  = OFF;

EXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT)
SELECT e.name, d.name AS department
FROM   employees e
JOIN   departments d ON e.department_id = d.id;

RESET enable_nestloop;
RESET enable_hashjoin;
