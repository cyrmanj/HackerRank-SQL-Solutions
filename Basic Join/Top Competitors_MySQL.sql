-- Query name: Top Competitors
-- Subdomain: Basic Join
-- Difficulty: Medium
-- Concepts: Multi-table joins, GROUP BY, HAVING, COUNT(DISTINCT), multi-column sorting
-- Platform: HackerRank
-- Language: MySQL

with full_scores as (
SELECT
ch.challenge_id, dif.score as max_score
from challenges ch join difficulty dif on dif.difficulty_level = ch.difficulty_level
),
hackers_scores as (
select 
sub.hacker_id, count(distinct sub.challenge_id) as full_score_challenges    
from submissions sub join full_scores fs on sub.challenge_id = fs.challenge_id  
where sub.score = fs.max_score
group by sub.hacker_id
having count(distinct sub.challenge_id) > 1
)
select h.hacker_id, h.name
from hackers_scores hs join hackers h on h.hacker_id = hs.hacker_id
order by hs.full_score_challenges desc, h.hacker_id asc;


