select * from dbt_dgomon.snowplow_students
order by student_id

-- 1. configure the source
-- 2. Add a yml file in the snapshots directory
-- 3. Choose the correct parameters
-- 4. Run with dbt snapshot (run it more than once, check changes)



-- use dbt docs on snapshots for help on config