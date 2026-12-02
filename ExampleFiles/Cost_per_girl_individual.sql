use exedradata;

SELECT *
FROM hrt_lvl;

SELECT *
FROM kiokus
INNER JOIN 
book_lvl ON book_lvl.id >= skill_level;

#mg cost per girl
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
GROUP BY kiokus.id;

# book cost per girl
SELECT kiokus.id, 
    SUM(grimoires) AS grimoires,
    SUM(codexes) AS codexes,
    SUM(scrolls) AS scrolls
FROM kiokus
INNER JOIN
    magical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id
INNER JOIN 
    book_lvl ON book_lvl.id >= skill_level
GROUP BY kiokus.id;

# xp cost per girl
SELECT kiokus.id, 
    SUM(xp_needed) AS xp
FROM kiokus
INNER JOIN
    magical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id
INNER JOIN 
    xp_lvl ON xp_lvl.id >= experience_level
GROUP BY kiokus.id;

# heart cost per girl
SELECT kiokus.id, 
    SUM(hs_needed) AS heart_sand
FROM kiokus
INNER JOIN
    magical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id
INNER JOIN 
    hrt_lvl ON hrt_lvl.id >= heart_phial_level
GROUP BY kiokus.id;