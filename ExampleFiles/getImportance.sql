use exedradata;

#gets the impotance of each item in rows, in order of importance.

WITH importance_row AS(
	#getting importance of getting each material
	WITH total_cost AS(
		#getting total cost to level all kioku to max
		WITH per_girl_cost AS(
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
				mg_cost.prism_cores AS prism_cores,
				mg_cost.prism_orbs AS prism_orbs,
				mg_cost.prism_gems AS prism_gems,
				mg_cost.prism_stones AS prism_stones,
				mg_cost.elemental_cores AS elemental_cores,
				mg_cost.elemental_orbs AS elemental_orbs,
				mg_cost.elemental_gems AS elemental_gems,
				mg_cost.elemental_stones AS elemental_stones,
				book_cost.grimoires AS grimoires,
				book_cost.codexes AS codexes,
				book_cost.scrolls AS scrolls,
				xp_cost.xp AS xp,
				heart_cost.heart_sand
			FROM kiokus
			INNER JOIN magical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id
			INNER JOIN elements_table ON elements_table.id = kiokus.element_id
			INNER JOIN roles_table ON roles_table.id = kiokus.role_id
			INNER JOIN mg_cost ON mg_cost.id = kiokus.id
			INNER JOIN book_cost ON book_cost.id = kiokus.id
			INNER JOIN xp_cost ON xp_cost.id = kiokus.id
			INNER JOIN heart_cost ON heart_cost.id = kiokus.id
		)
		SELECT 
			min(id) as id,
			(SUM(prism_cores))AS prism_cores,
			(SUM(prism_orbs))AS prism_orbs,
			(SUM(prism_gems))AS prism_gems,
			(SUM(prism_stones))AS prism_stones,
			(SELECT SUM(elemental_cores) FROM per_girl_cost WHERE element ="fire") AS fire_cores,
			(SELECT SUM(elemental_cores) FROM per_girl_cost WHERE element ="water")AS water_cores,
			(SELECT SUM(elemental_cores) FROM per_girl_cost WHERE element ="forest")AS forest_cores,
			(SELECT SUM(elemental_cores) FROM per_girl_cost WHERE element ="light")AS light_cores,
			(SELECT SUM(elemental_cores) FROM per_girl_cost WHERE element ="dark")AS dark_cores,
			(SELECT SUM(elemental_cores) FROM per_girl_cost WHERE element ="void")AS void_cores,
			(SELECT SUM(elemental_orbs) FROM per_girl_cost WHERE element ="fire") AS fire_orbs,
			(SELECT SUM(elemental_orbs) FROM per_girl_cost WHERE element ="water")AS water_orbs,
			(SELECT SUM(elemental_orbs) FROM per_girl_cost WHERE element ="forest")AS forest_orbs,
			(SELECT SUM(elemental_orbs) FROM per_girl_cost WHERE element ="light")AS light_orbs,
			(SELECT SUM(elemental_orbs) FROM per_girl_cost WHERE element ="dark")AS dark_orbs,
			(SELECT SUM(elemental_orbs) FROM per_girl_cost WHERE element ="void")AS void_orbs,
			(SELECT SUM(elemental_gems) FROM per_girl_cost WHERE element ="fire") AS fire_gems,
			(SELECT SUM(elemental_gems) FROM per_girl_cost WHERE element ="water")AS water_gems,
			(SELECT SUM(elemental_gems) FROM per_girl_cost WHERE element ="forest")AS forest_gems,
			(SELECT SUM(elemental_gems) FROM per_girl_cost WHERE element ="light")AS light_gems,
			(SELECT SUM(elemental_gems) FROM per_girl_cost WHERE element ="dark")AS dark_gems,
			(SELECT SUM(elemental_gems) FROM per_girl_cost WHERE element ="void")AS void_gems,
			(SELECT SUM(elemental_stones) FROM per_girl_cost WHERE element ="fire") AS fire_stones,
			(SELECT SUM(elemental_stones) FROM per_girl_cost WHERE element ="water")AS water_stones,
			(SELECT SUM(elemental_stones) FROM per_girl_cost WHERE element ="forest")AS forest_stones,
			(SELECT SUM(elemental_stones) FROM per_girl_cost WHERE element ="light")AS light_stones,
			(SELECT SUM(elemental_stones) FROM per_girl_cost WHERE element ="dark")AS dark_stones,
			(SELECT SUM(elemental_stones) FROM per_girl_cost WHERE element ="void")AS void_stones,
			(SUM(grimoires))AS grimoires,
			(SUM(codexes))AS codexes,
			(SUM(scrolls))AS scrolls,
			(SUM(xp))AS xp,
			(SUM(heart_sand))AS heart_sand
		FROM per_girl_cost
	)
	Select 
		1 as id,
		#prism
		round(total_cost.prism_cores/(in_inv.prism_cores+1),2) as prism_cores,
		round(total_cost.prism_orbs/(in_inv.prism_orbs+1),2) as prism_orbs,
		round(total_cost.prism_gems/(in_inv.prism_gems+1),2) as prism_gems,
		round(total_cost.prism_stones/(in_inv.prism_stones+1),2) as prism_stones,
		#fire
		round(total_cost.fire_cores/(in_inv.fire_cores+1),2) as fire_cores,
		round(total_cost.fire_orbs/(in_inv.fire_orbs+1),2) as fire_orbs,
		round(total_cost.fire_gems/(in_inv.fire_gems+1),2) as fire_gems,
		round(total_cost.fire_stones/(in_inv.fire_stones+1),2) as fire_stones,
		#water
		round(total_cost.water_cores/(in_inv.water_cores+1),2) as water_cores,
		round(total_cost.water_orbs/(in_inv.water_orbs+1),2) as water_orbs,
		round(total_cost.water_gems/(in_inv.water_gems+1),2) as water_gems,
		round(total_cost.water_stones/(in_inv.water_stones+1),2) as water_stones,
		#forest
		round(total_cost.forest_cores/(in_inv.forest_cores+1),2) as forest_cores,
		round(total_cost.forest_orbs/(in_inv.forest_orbs+1),2) as forest_orbs,
		round(total_cost.forest_gems/(in_inv.forest_gems+1),2) as forest_gems,
		round(total_cost.forest_stones/(in_inv.forest_stones+1),2) as forest_stones,
		#light
		round(total_cost.light_cores/(in_inv.light_cores+1),2) as light_cores,
		round(total_cost.light_orbs/(in_inv.light_orbs+1),2) as light_orbs,
		round(total_cost.light_gems/(in_inv.light_gems+1),2) as light_gems,
		round(total_cost.light_stones/(in_inv.light_stones+1),2) as light_stones,
		#dark
		round(total_cost.dark_cores/(in_inv.dark_cores+1),2) as dark_cores,
		round(total_cost.dark_orbs/(in_inv.dark_orbs+1),2) as dark_orbs,
		round(total_cost.dark_gems/(in_inv.dark_gems+1),2) as dark_gems,
		round(total_cost.dark_stones/(in_inv.dark_stones+1),2) as dark_stones,
		#void
		round(total_cost.void_cores/(in_inv.void_cores+1),2) as void_cores,
		round(total_cost.void_orbs/(in_inv.void_orbs+1),2) as void_orbs,
		round(total_cost.void_gems/(in_inv.void_gems+1),2) as void_gems,
		round(total_cost.void_stones/(in_inv.void_stones+1),2) as void_stones,
		#books
		round(total_cost.grimoires/(in_inv.grimoires+1),2) as grimoires,
		round(total_cost.codexes/(in_inv.codexes+1),2) as codexes,
		round(total_cost.scrolls/(in_inv.scrolls+1),2) as scrolls,
		#xp
		round(total_cost.xp/(in_inv.xp+1),2) as xp,
		#heart sand
		round(total_cost.heart_sand/(in_inv.heart_sand_large*10000+in_inv.heart_sand_small*100+1),2) as heart_sand
	FROM total_cost
	Inner join in_inv ON in_inv.id = total_cost.id
)# this next section is just to unpivot and order the data.
SELECT x.* #used https://stackoverflow.com/questions/15184381/mysql-how-to-unpivot-columns-to-rows to learn how to unpivot
FROM importance_row
cross join lateral (values
	row("prism_cores",prism_cores),
	row("prism_orbs",prism_orbs),
	row("prism_gems",prism_gems),
	row("prism_stones",prism_stones),
	#fire
	row("fire_cores",fire_cores),
	row("fire_orbs",fire_orbs),
	row("fire_gems",fire_gems),
	row("fire_stones",fire_stones),
	#water
	row("water_cores",water_cores),
	row("water_orbs",water_orbs),
	row("water_gems",water_gems),
	row("water_stones",water_stones),
	#forest
	row("forest_cores",forest_cores),
	row("forest_orbs",forest_orbs),
	row("forest_gems",forest_gems),
	row("forest_stones",forest_stones),
	#light
	row("light_cores",light_cores),
	row("light_orbs",light_orbs),
	row("light_gems",light_gems),
	row("light_stones",light_stones),
	#dark
	row("dark_cores",dark_cores),
	row("dark_orbs",dark_orbs),
	row("dark_gems",dark_gems),
	row("dark_stones",dark_stones),
	#void
	row("void_cores",void_cores),
	row("void_orbs",void_orbs),
	row("void_gems",void_gems),
	row("void_stones",void_stones),
	#books
	row("grimoires",grimoires),
	row("codexes",codexes),
	row("scrolls",scrolls),
	#xp and heartsand
	row("xp",xp),
	row("heart_sand",heart_sand)
) AS x(item,importance)
order by importance desc