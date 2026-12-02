use exedradata;

#total cost per girl
WITH mg_cost AS(
    SELECT kiokus.id, 
        SUM(prism_cores) AS prism_cores,
        SUM(prism_orbs)AS prism_orbs,
        SUM(prism_gems)AS prism_gems,
        SUM(prism_stones)AS prism_stones,
        SUM(elemental_cores)AS elemental_cores,
        SUM(elemental_orbs)AS elemental_orbs,
        SUM(elemental_gems)AS elemental_gems,
        SUM(elemental_stones)AS elemental_stones
    FROM kiokus
    INNER JOIN
        magical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id
    INNER JOIN 
        mg_lvl ON mg_lvl.id >= magic_level #AND mg_lvl.id <=130 good to know
    GROUP BY kiokus.id
), book_cost AS(
    SELECT kiokus.id, 
        SUM(grimoires) AS grimoires,
        SUM(codexes) AS codexes,
        SUM(scrolls) AS scrolls
    FROM kiokus
    INNER JOIN
        magical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id
    INNER JOIN 
        book_lvl ON book_lvl.id >= skill_level
    GROUP BY kiokus.id
), xp_cost AS(
    SELECT kiokus.id, 
        SUM(xp_needed) AS xp
    FROM kiokus
    INNER JOIN
        magical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id
    INNER JOIN 
        xp_lvl ON xp_lvl.id >= experience_level
    GROUP BY kiokus.id
), heart_cost AS(
    SELECT kiokus.id, 
        SUM(hs_needed) AS heart_sand
    FROM kiokus
    INNER JOIN
        magical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id
    INNER JOIN 
        hrt_lvl ON hrt_lvl.id >= heart_phial_level
    GROUP BY kiokus.id
)
SELECT kiokus.id, 
    kioku_name, 
    magical_girl_table.name,
    elements_table.element,
    roles_table.role,
    mg_cost.*,
    book_cost.*,
    xp_cost.*,
    heart_cost.*
FROM kiokus
INNER JOIN magical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id
INNER JOIN elements_table ON elements_table.id = kiokus.element_id
INNER JOIN roles_table ON roles_table.id = kiokus.role_id
INNER JOIN mg_cost ON mg_cost.id = kiokus.id
INNER JOIN book_cost ON book_cost.id = kiokus.id
INNER JOIN xp_cost ON xp_cost.id = kiokus.id
INNER JOIN heart_cost ON heart_cost.id = kiokus.id