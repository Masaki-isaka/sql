-- =============================================
-- Nested Loop サンプル
-- テーブル作成・データ投入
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
    department_id INT REFERENCES departments(id)
);

INSERT INTO departments VALUES
    (1, '開発部'),
    (2, '営業部'),
    (3, '人事部');

INSERT INTO employees VALUES
    (1,  '田中 一郎',   1),
    (2,  '鈴木 花子',   2),
    (3,  '佐藤 次郎',   1),
    (4,  '高橋 美咲',   3),
    (5,  '伊藤 健太',   2),
    (6,  '渡辺 さくら', 1),
    (7,  '山本 隆',     3),
    (8,  '中村 葵',     2),
    (9,  '小林 誠',     1),
    (10, '加藤 彩',     3);

ANALYZE departments;
ANALYZE employees;
