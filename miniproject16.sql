-- Table: support_tickets
CREATE TABLE support_tickets (
    ticket_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    issue TEXT,
    escalation_level VARCHAR(20), -- 'Agent', 'Supervisor', 'Manager'
    handler_name VARCHAR(100),
    response_time INT, -- in minutes
    support_time DATETIME
);

-- Recursive CTE: Show escalation flow per ticket
WITH RECURSIVE escalation_flow AS (
    SELECT ticket_id, escalation_level, handler_name, 1 AS level
    FROM support_tickets
    WHERE escalation_level = 'Agent'

    UNION ALL

    SELECT s.ticket_id, s.escalation_level, s.handler_name, ef.level + 1
    FROM support_tickets s
    JOIN escalation_flow ef ON s.ticket_id = ef.ticket_id
    WHERE (ef.escalation_level = 'Agent' AND s.escalation_level = 'Supervisor')
       OR (ef.escalation_level = 'Supervisor' AND s.escalation_level = 'Manager')
)
SELECT * FROM escalation_flow;

-- Order support interactions
SELECT *,
  ROW_NUMBER() OVER (PARTITION BY ticket_id ORDER BY support_time) AS support_order
FROM support_tickets;

-- Rank most escalated agents
SELECT handler_name,
  COUNT(*) AS escalations,
  RANK() OVER (ORDER BY COUNT(*) DESC) AS escalation_rank
FROM support_tickets
WHERE escalation_level = 'Agent'
GROUP BY handler_name;

-- Compare resolution time
SELECT *,
  LAG(response_time) OVER (PARTITION BY ticket_id ORDER BY support_time) AS prev_response_time
FROM support_tickets;
