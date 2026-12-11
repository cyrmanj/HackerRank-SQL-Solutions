-- Query name: Top Competitors
-- Subdomain: Basic Join
-- Difficulty: Medium
-- Concepts: Multi-table joins, GROUP BY, HAVING, COUNT(DISTINCT), multi-column sorting
-- Platform: HackerRank
-- Language: DB2

SELECT h.hacker_id, h.name
from(
    select sub.hacker_id, 
    count(distinct sub.challenge_id) as full_score_challenges    
    from submissions sub 
    join challenges ch on ch.challenge_id = sub.challenge_id
    join difficulty dif on dif.difficulty_level = ch.difficulty_level
    where sub.score = dif.score
    group by sub.hacker_id
    having count(distinct sub.challenge_id) > 1
) hs
join hackers h on h.hacker_id = hs.hacker_id
order by hs.full_score_challenges desc, h.hacker_id asc;


