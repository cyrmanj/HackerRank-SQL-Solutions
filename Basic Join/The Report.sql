-- Query name: The Report
-- Subdomain: Basic Join
-- Difficulty: Medium
-- Concepts: Non-equi join (JOIN ... ON BETWEEN), CASE expression, conditional ORDER BY, multi-column sorting
-- Platform: HackerRank

select
case when g.grade < 8 then 'NULL' else s.name end, 
g.grade, s.marks
From
Students s join Grades g on s.Marks between g.Min_Mark and g.Max_Mark
order by grade desc,
case when g.grade >= 8 then s.name end asc,
case when g.grade < 8 then s.marks end asc;