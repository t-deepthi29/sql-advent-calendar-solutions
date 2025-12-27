-- SQL Advent Calendar - Day 6
-- Title: Ski Resort Snowfall Rankings
-- Difficulty: hard
--
-- Question:
-- Buddy is planning a winter getaway and wants to rank ski resorts by annual snowfall. Can you help him bucket these ski resorts into quartiles?
--
-- Buddy is planning a winter getaway and wants to rank ski resorts by annual snowfall. Can you help him bucket these ski resorts into quartiles?
--

-- Table Schema:
-- Table: resort_monthly_snowfall
--   resort_id: INT
--   resort_name: VARCHAR
--   snow_month: INT
--   snowfall_inches: DECIMAL
--

-- My Solution:

with annual_snow as(select resort_id, resort_name,
  sum(snowfall_inches) as total_annual_snowfall
  from resort_monthly_snowfall
  group by resort_id, resort_name),
snow_quartiles as (select resort_id, resort_name, total_annual_snowfall,
  ntile(4) over(order by total_annual_snowfall desc) as snowfall_quartile
  from annual_snow)
select * from snow_quartiles
order by snowfall_quartile, total_annual_snowfall desc;
