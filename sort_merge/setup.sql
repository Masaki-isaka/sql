-- =============================================
-- Sort Merge（Merge Join）サンプル
-- テーブル作成・データ投入
-- 両テーブルの結合キーにインデックスあり
-- =============================================

CREATE DATABASE blog_sample;
\c blog_sample

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    id   INT PRIMARY KEY,   -- PK = インデックスあり
    name TEXT NOT NULL
);

CREATE TABLE employees (
    id            INT PRIMARY KEY,
    name          TEXT NOT NULL,
    department_id INT
);

-- departments を1,000行生成
INSERT INTO departments (id, name)
SELECT i, '部署_' || i
FROM generate_series(1, 1000) AS i;

-- employees を100,000行生成
INSERT INTO employees (id, name, department_id)
SELECT
    i,
    '社員_' || i,
    (i % 1000) + 1
FROM generate_series(1, 100000) AS i;

-- 結合キーにインデックスを作成（ソート済みアクセスを可能にする）
CREATE INDEX idx_employees_dept ON employees(department_id);

ANALYZE departments;
ANALYZE employees;
