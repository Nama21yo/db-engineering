-- Task 7 (AdventureWorks, PostgreSQL)
-- Recursive subordination chains from Employee hierarchy.
--
-- Important schema note:
-- This PostgreSQL AdventureWorks port does not expose a direct ManagerID column.
-- Hierarchy is stored in "OrganizationNode" path strings (for example '/1/1/4/2/').
-- We first derive manager->employee edges by mapping each node to its parent node.
--
-- Parent-node logic:
-- parent_node = regexp_replace(child_node, '[^/]+/$', '')
-- For top-level nodes like '/1/', parent_node becomes '/', which is mapped to
-- the root employee with NULL OrganizationNode.

WITH RECURSIVE edges AS (
    SELECT
        c."BusinessEntityID" AS employee_id,
        p."BusinessEntityID" AS manager_id
    FROM "HumanResources"."Employee" c
    LEFT JOIN "HumanResources"."Employee" p
        ON p."OrganizationNode" = regexp_replace(c."OrganizationNode", '[^/]+/$', '')
        OR (
            p."OrganizationNode" IS NULL
            AND regexp_replace(c."OrganizationNode", '[^/]+/$', '') = '/'
        )
),
chains AS (
    -- Root chains
    SELECT
        employee_id AS root_id,
        employee_id AS current_id,
        employee_id::text AS chain,
        1 AS depth
    FROM edges
    WHERE manager_id IS NULL

    UNION ALL

    -- Extend chain by one subordinate step
    SELECT
        ch.root_id,
        e.employee_id AS current_id,
        ch.chain || ' -> ' || e.employee_id::text AS chain,
        ch.depth + 1 AS depth
    FROM chains ch
    JOIN edges e
        ON e.manager_id = ch.current_id
)
SELECT
    root_id,
    current_id,
    depth,
    chain
FROM chains
ORDER BY depth DESC, chain;

-- Optional dedup idea:
-- If you only want maximal chains (leaf endpoints), filter chains where current_id
-- does not appear as a manager in edges.

