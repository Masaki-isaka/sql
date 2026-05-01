-- =============================================
-- Nested Loop 実行計画取得
-- =============================================
\c blog_sample

EXPLAIN (ANALYZE, BUFFERS, FORMAT TEXT)
SELECT e.name, d.name AS department
FROM   employees e
JOIN   departments d ON e.department_id = d.id;
