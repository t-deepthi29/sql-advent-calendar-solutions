-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

with daily_counts as (select date(m.sent_at) as msg_date, u.user_name,
  count(*) as total_messages from npn_messages m
  join npn_users u 
  on m.sender_id = u.user_id
  group by date(m.sent_at), u.user_name
  ),
top_users as (select msg_date, user_name, total_messages,
  rank() over(partition by msg_date order by total_messages desc) as rnk
  from daily_counts
  )
select msg_date, user_name, total_messages from top_users
where rnk = 1
order by msg_date, user_name;
