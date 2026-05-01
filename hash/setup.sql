-- =============================================
-- Hash Join サンプル
-- テーブル作成・データ投入
-- インデックスなし・大テーブル×大テーブル
-- =============================================

CREATE DATABASE blog_sample;
\c blog_sample

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    id   INT PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE employees (
    id            INT PRIMARY KEY,
    name          TEXT NOT NULL,
    department_id INT   -- インデックスなし
);

-- departments を10,000行生成
INSERT INTO departments (id, name)
SELECT i, '部署_' || i
FROM generate_series(1, 10000) AS i;

-- employees を1,000,000行生成
INSERT INTO employees (id, name, department_id)
SELECT
    i,
    '社員_' || i,
    (i % 10000) + 1
FROM generate_series(1, 1000000) AS i;

ANALYZE departments;
ANALYZE employees;
