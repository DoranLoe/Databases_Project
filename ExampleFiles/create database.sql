create database exedradata;
use exedradata;


#creating the entire whole database

#creating every table in the database
CREATE TABLE IF NOT EXISTS source_table (
id INTEGER AUTO_INCREMENT PRIMARY KEY,
source TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS magical_girl_table (
id INTEGER AUTO_INCREMENT PRIMARY KEY,
name TEXT NOT NULL,
source_id INTEGER,
FOREIGN KEY (source_id) REFERENCES source_table(id)
);

CREATE TABLE IF NOT EXISTS elements_table (
id INTEGER AUTO_INCREMENT PRIMARY KEY,
element TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS roles_table (
id INTEGER AUTO_INCREMENT PRIMARY KEY,
role TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS mg_lvl (
id INTEGER AUTO_INCREMENT PRIMARY KEY,
prism_cores INTEGER,
prism_orbs INTEGER,
prism_gems INTEGER,
prism_stones INTEGER,
elemental_cores INTEGER,
elemental_orbs INTEGER,
elemental_gems INTEGER,
elemental_stones INTEGER
);

CREATE TABLE IF NOT EXISTS book_lvl (
id INTEGER AUTO_INCREMENT PRIMARY KEY,
grimoires INTEGER,
codexes INTEGER,
scrolls INTEGER
);

CREATE TABLE IF NOT EXISTS xp_lvl (
id INTEGER AUTO_INCREMENT PRIMARY KEY,
xp_needed INTEGER
);

CREATE TABLE IF NOT EXISTS hrt_lvl (
id INTEGER AUTO_INCREMENT PRIMARY KEY,
hs_needed INTEGER
);

CREATE TABLE IF NOT EXISTS in_inv (
id INTEGER AUTO_INCREMENT PRIMARY KEY,
prism_cores INTEGER,
prism_orbs INTEGER,
prism_gems INTEGER,
prism_stones INTEGER,
fire_cores INTEGER,
fire_orbs INTEGER,
fire_gems INTEGER,
fire_stones INTEGER,
water_cores INTEGER,
water_orbs INTEGER,
water_gems INTEGER,
water_stones INTEGER,
forest_cores INTEGER,
forest_orbs INTEGER,
forest_gems INTEGER,
forest_stones INTEGER,
light_cores INTEGER,
light_orbs INTEGER,
light_gems INTEGER,
light_stones INTEGER,
dark_cores INTEGER,
dark_orbs INTEGER,
dark_gems INTEGER,
dark_stones INTEGER,
void_cores INTEGER,
void_orbs INTEGER,
void_gems INTEGER,
void_stones INTEGER,
grimoires INTEGER,
codexes INTEGER,
scrolls INTEGER,
xp INTEGER,
heart_sand_large INTEGER,
heart_sand_small INTEGER
);

CREATE TABLE IF NOT EXISTS in_inv (
prism_cores INTEGER,
prism_orbs INTEGER,
prism_gems INTEGER,
prism_stones INTEGER,
fire_cores INTEGER,
fire_orbs INTEGER,
fire_gems INTEGER,
fire_stones INTEGER,
water_cores INTEGER,
water_orbs INTEGER,
water_gems INTEGER,
water_stones INTEGER,
forest_cores INTEGER,
forest_orbs INTEGER,
forest_gems INTEGER,
forest_stones INTEGER,
light_cores INTEGER,
light_orbs INTEGER,
light_gems INTEGER,
light_stones INTEGER,
dark_cores INTEGER,
dark_orbs INTEGER,
dark_gems INTEGER,
dark_stones INTEGER,
void_cores INTEGER,
void_orbs INTEGER,
void_gems INTEGER,
void_stones INTEGER,
grimoires INTEGER,
codexes INTEGER,
scrolls INTEGER,
xp INTEGER,
heart_sand_large INTEGER,
heart_sand_small INTEGER
);

CREATE TABLE IF NOT EXISTS kiokus (
id INTEGER AUTO_INCREMENT PRIMARY KEY,
kioku_name TEXT NOT NULL,
magical_girl_id INTEGER,
role_id INTEGER,
element_id INTEGER,
magic_level INTEGER,
skill_level INTEGER,
experience_level INTEGER,
heart_phial_level INTEGER,
ascension INTEGER,
FOREIGN KEY (magical_girl_id) REFERENCES magical_girl_table(id),
FOREIGN KEY (role_id) REFERENCES roles_table(id),
FOREIGN KEY (element_id) REFERENCES elements_table(id),
FOREIGN KEY (magic_level) REFERENCES mg_lvl(id),
FOREIGN KEY (skill_level) REFERENCES book_lvl(id),
FOREIGN KEY (experience_level) REFERENCES xp_lvl(id),
FOREIGN KEY (heart_phial_level) REFERENCES hrt_lvl(id)
);



#filling out the various upgrade tables
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,5);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,5);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,5);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,10);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,10);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,50,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,0,0,0,0,15);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,5,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,5,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,5,100,0,0,0,15);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,5,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,5,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,5,100,0,0,0,15);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,5,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,5,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,5,100,0,0,0,20);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,5,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,5,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,5,100,0,0,0,20);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,0,20);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,5,25);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,5,25);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,5,25);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,10,100,0,0,10,30);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,100,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,15,100,0,0,30,50);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,200,0,0,10,30);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,200,0,0,10,20);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,200,0,0,10,30);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,15,200,0,0,10,20);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,15,35);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,10,20);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,1,15,35);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,10,20);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,20,200,0,1,15,35);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,200,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,25,200,0,0,10,20);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,2,20,40);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,2,10,20);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,25,300,0,2,20,40);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,30,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,30,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,30,300,0,2,0,10);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,30,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,30,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,30,300,0,3,30,50);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,30,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,30,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,30,300,0,3,10,20);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,30,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,30,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,30,300,0,3,30,50);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,30,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,30,300,0,0,0,0);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,30,300,0,3,30,50);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,60,400,0,0,0,50);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,60,400,0,3,30,50);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,60,400,0,0,0,50);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(1,1,60,400,1,3,35,50);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,90,500,0,0,0,60);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,90,500,1,4,40,60);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(1,1,90,500,0,0,0,60);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,1,90,500,2,4,45,60);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,2,120,700,0,0,0,80);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(1,2,120,700,2,4,50,80);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(1,2,120,800,0,4,50,100);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,2,120,800,2,0,0,100);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(1,2,120,800,0,4,50,100);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,2,160,1000,2,0,0,100);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(1,2,160,1000,0,5,50,120);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,2,160,1000,2,0,0,120);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(1,3,180,1200,0,5,60,120);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(1,3,180,1200,3,6,60,120);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(2,3,200,1200,3,6,60,160);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(2,3,200,1200,3,6,70,160);
INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) 
VALUES(0,0,0,0,0,0,0,0);

INSERT INTO in_inv VALUES (1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO book_lvl (scrolls, codexes, grimoires)VALUES(10,0,0);
INSERT INTO book_lvl (scrolls, codexes, grimoires)VALUES(20,3,0);
INSERT INTO book_lvl (scrolls, codexes, grimoires)VALUES(30,5,1);
INSERT INTO book_lvl (scrolls, codexes, grimoires)VALUES(50,9,2);
INSERT INTO book_lvl (scrolls, codexes, grimoires)VALUES(70,12,3);
INSERT INTO book_lvl (scrolls, codexes, grimoires)VALUES(90,18,5);
INSERT INTO book_lvl (scrolls, codexes, grimoires)VALUES(120,24,7);
INSERT INTO book_lvl (scrolls, codexes, grimoires)VALUES(160,36,10);
INSERT INTO book_lvl (scrolls, codexes, grimoires)VALUES(200,48,12);
INSERT INTO book_lvl (scrolls, codexes, grimoires)VALUES(0,0,0);
INSERT INTO xp_lvl (xp_needed) VALUES(30);
INSERT INTO xp_lvl (xp_needed) VALUES(42);
INSERT INTO xp_lvl (xp_needed) VALUES(57);
INSERT INTO xp_lvl (xp_needed) VALUES(75);
INSERT INTO xp_lvl (xp_needed) VALUES(95);
INSERT INTO xp_lvl (xp_needed) VALUES(117);
INSERT INTO xp_lvl (xp_needed) VALUES(142);
INSERT INTO xp_lvl (xp_needed) VALUES(170);
INSERT INTO xp_lvl (xp_needed) VALUES(200);
INSERT INTO xp_lvl (xp_needed) VALUES(232);
INSERT INTO xp_lvl (xp_needed) VALUES(267);
INSERT INTO xp_lvl (xp_needed) VALUES(305);
INSERT INTO xp_lvl (xp_needed) VALUES(345);
INSERT INTO xp_lvl (xp_needed) VALUES(445);
INSERT INTO xp_lvl (xp_needed) VALUES(547);
INSERT INTO xp_lvl (xp_needed) VALUES(652);
INSERT INTO xp_lvl (xp_needed) VALUES(760);
INSERT INTO xp_lvl (xp_needed) VALUES(870);
INSERT INTO xp_lvl (xp_needed) VALUES(982);
INSERT INTO xp_lvl (xp_needed) VALUES(1097);
INSERT INTO xp_lvl (xp_needed) VALUES(1215);
INSERT INTO xp_lvl (xp_needed) VALUES(1335);
INSERT INTO xp_lvl (xp_needed) VALUES(1457);
INSERT INTO xp_lvl (xp_needed) VALUES(1582);
INSERT INTO xp_lvl (xp_needed) VALUES(1710);
INSERT INTO xp_lvl (xp_needed) VALUES(1840);
INSERT INTO xp_lvl (xp_needed) VALUES(1972);
INSERT INTO xp_lvl (xp_needed) VALUES(2107);
INSERT INTO xp_lvl (xp_needed) VALUES(2245);
INSERT INTO xp_lvl (xp_needed) VALUES(2385);
INSERT INTO xp_lvl (xp_needed) VALUES(2527);
INSERT INTO xp_lvl (xp_needed) VALUES(2672);
INSERT INTO xp_lvl (xp_needed) VALUES(2820);
INSERT INTO xp_lvl (xp_needed) VALUES(2970);
INSERT INTO xp_lvl (xp_needed) VALUES(3122);
INSERT INTO xp_lvl (xp_needed) VALUES(3277);
INSERT INTO xp_lvl (xp_needed) VALUES(3435);
INSERT INTO xp_lvl (xp_needed) VALUES(3595);
INSERT INTO xp_lvl (xp_needed) VALUES(3757);
INSERT INTO xp_lvl (xp_needed) VALUES(3922);
INSERT INTO xp_lvl (xp_needed) VALUES(4090);
INSERT INTO xp_lvl (xp_needed) VALUES(4260);
INSERT INTO xp_lvl (xp_needed) VALUES(4432);
INSERT INTO xp_lvl (xp_needed) VALUES(4607);
INSERT INTO xp_lvl (xp_needed) VALUES(4785);
INSERT INTO xp_lvl (xp_needed) VALUES(4965);
INSERT INTO xp_lvl (xp_needed) VALUES(5147);
INSERT INTO xp_lvl (xp_needed) VALUES(5332);
INSERT INTO xp_lvl (xp_needed) VALUES(5520);
INSERT INTO xp_lvl (xp_needed) VALUES(5820);
INSERT INTO xp_lvl (xp_needed) VALUES(6125);
INSERT INTO xp_lvl (xp_needed) VALUES(6435);
INSERT INTO xp_lvl (xp_needed) VALUES(6750);
INSERT INTO xp_lvl (xp_needed) VALUES(7070);
INSERT INTO xp_lvl (xp_needed) VALUES(7395);
INSERT INTO xp_lvl (xp_needed) VALUES(7725);
INSERT INTO xp_lvl (xp_needed) VALUES(8060);
INSERT INTO xp_lvl (xp_needed) VALUES(8400);
INSERT INTO xp_lvl (xp_needed) VALUES(8745);
INSERT INTO xp_lvl (xp_needed) VALUES(9095);
INSERT INTO xp_lvl (xp_needed) VALUES(9450);
INSERT INTO xp_lvl (xp_needed) VALUES(9810);
INSERT INTO xp_lvl (xp_needed) VALUES(10175);
INSERT INTO xp_lvl (xp_needed) VALUES(10545);
INSERT INTO xp_lvl (xp_needed) VALUES(10920);
INSERT INTO xp_lvl (xp_needed) VALUES(11300);
INSERT INTO xp_lvl (xp_needed) VALUES(11685);
INSERT INTO xp_lvl (xp_needed) VALUES(12075);
INSERT INTO xp_lvl (xp_needed) VALUES(12440);
INSERT INTO xp_lvl (xp_needed) VALUES(12940);
INSERT INTO xp_lvl (xp_needed) VALUES(13450);
INSERT INTO xp_lvl (xp_needed) VALUES(13970);
INSERT INTO xp_lvl (xp_needed) VALUES(14500);
INSERT INTO xp_lvl (xp_needed) VALUES(15040);
INSERT INTO xp_lvl (xp_needed) VALUES(15590);
INSERT INTO xp_lvl (xp_needed) VALUES(16150);
INSERT INTO xp_lvl (xp_needed) VALUES(16720);
INSERT INTO xp_lvl (xp_needed) VALUES(17300);
INSERT INTO xp_lvl (xp_needed) VALUES(17890);
INSERT INTO xp_lvl (xp_needed) VALUES(18490);
INSERT INTO xp_lvl (xp_needed) VALUES(19100);
INSERT INTO xp_lvl (xp_needed) VALUES(19720);
INSERT INTO xp_lvl (xp_needed) VALUES(20350);
INSERT INTO xp_lvl (xp_needed) VALUES(20990);
INSERT INTO xp_lvl (xp_needed) VALUES(21640);
INSERT INTO xp_lvl (xp_needed) VALUES(22300);
INSERT INTO xp_lvl (xp_needed) VALUES(22970);
INSERT INTO xp_lvl (xp_needed) VALUES(23650);
INSERT INTO xp_lvl (xp_needed) VALUES(24340);
INSERT INTO xp_lvl (xp_needed) VALUES(25040);
INSERT INTO xp_lvl (xp_needed) VALUES(25750);
INSERT INTO xp_lvl (xp_needed) VALUES(26470);
INSERT INTO xp_lvl (xp_needed) VALUES(27200);
INSERT INTO xp_lvl (xp_needed) VALUES(27940);
INSERT INTO xp_lvl (xp_needed) VALUES(28690);
INSERT INTO xp_lvl (xp_needed) VALUES(29450);
INSERT INTO xp_lvl (xp_needed) VALUES(30220);
INSERT INTO xp_lvl (xp_needed) VALUES(31000);
INSERT INTO xp_lvl (xp_needed) VALUES(31800);
INSERT INTO xp_lvl (xp_needed) VALUES(32610);
INSERT INTO xp_lvl (xp_needed) VALUES(33430);
INSERT INTO xp_lvl (xp_needed) VALUES(34260);
INSERT INTO xp_lvl (xp_needed) VALUES(35100);
INSERT INTO xp_lvl (xp_needed) VALUES(35950);
INSERT INTO xp_lvl (xp_needed) VALUES(36810);
INSERT INTO xp_lvl (xp_needed) VALUES(37680);
INSERT INTO xp_lvl (xp_needed) VALUES(38560);
INSERT INTO xp_lvl (xp_needed) VALUES(39450);
INSERT INTO xp_lvl (xp_needed) VALUES(40350);
INSERT INTO xp_lvl (xp_needed) VALUES(41260);
INSERT INTO xp_lvl (xp_needed) VALUES(42180);
INSERT INTO xp_lvl (xp_needed) VALUES(43110);
INSERT INTO xp_lvl (xp_needed) VALUES(44050);
INSERT INTO xp_lvl (xp_needed) VALUES(45000);
INSERT INTO xp_lvl (xp_needed) VALUES(45960);
INSERT INTO xp_lvl (xp_needed) VALUES(46930);
INSERT INTO xp_lvl (xp_needed) VALUES(47910);
INSERT INTO xp_lvl (xp_needed) VALUES(48900);
INSERT INTO xp_lvl (xp_needed) VALUES(49900);
INSERT INTO xp_lvl (xp_needed) VALUES(70800);
INSERT INTO xp_lvl (xp_needed) VALUES(71820);
INSERT INTO xp_lvl (xp_needed) VALUES(72860);
INSERT INTO xp_lvl (xp_needed) VALUES(73920);
INSERT INTO xp_lvl (xp_needed) VALUES(75000);
INSERT INTO xp_lvl (xp_needed) VALUES(86080);
INSERT INTO xp_lvl (xp_needed) VALUES(87180);
INSERT INTO xp_lvl (xp_needed) VALUES(88310);
INSERT INTO xp_lvl (xp_needed) VALUES(89470);
INSERT INTO xp_lvl (xp_needed) VALUES(90660);
INSERT INTO xp_lvl (xp_needed) VALUES(106850);
INSERT INTO xp_lvl (xp_needed) VALUES(108060);
INSERT INTO xp_lvl (xp_needed) VALUES(109310);
INSERT INTO xp_lvl (xp_needed) VALUES(110600);
INSERT INTO xp_lvl (xp_needed) VALUES(111930);
INSERT INTO xp_lvl (xp_needed) VALUES(133260);
INSERT INTO xp_lvl (xp_needed) VALUES(134610);
INSERT INTO xp_lvl (xp_needed) VALUES(136010);
INSERT INTO xp_lvl (xp_needed) VALUES(137460);
INSERT INTO xp_lvl (xp_needed) VALUES(138960);
INSERT INTO xp_lvl (xp_needed) VALUES(140620);
INSERT INTO xp_lvl (xp_needed) VALUES(142280);
INSERT INTO xp_lvl (xp_needed) VALUES(143930);
INSERT INTO xp_lvl (xp_needed) VALUES(145570);
INSERT INTO xp_lvl (xp_needed) VALUES(147200);
INSERT INTO xp_lvl (xp_needed) VALUES(148970);
INSERT INTO xp_lvl (xp_needed) VALUES(150730);
INSERT INTO xp_lvl (xp_needed) VALUES(152480);
INSERT INTO xp_lvl (xp_needed) VALUES(154220);
INSERT INTO xp_lvl (xp_needed) VALUES(155940);
INSERT INTO xp_lvl (xp_needed) VALUES(157810);
INSERT INTO xp_lvl (xp_needed) VALUES(159680);
INSERT INTO xp_lvl (xp_needed) VALUES(161530);
INSERT INTO xp_lvl (xp_needed) VALUES(163370);
INSERT INTO xp_lvl (xp_needed) VALUES(165200);
INSERT INTO xp_lvl (xp_needed) VALUES(167180);
INSERT INTO xp_lvl (xp_needed) VALUES(169160);
INSERT INTO xp_lvl (xp_needed) VALUES(171120);
INSERT INTO xp_lvl (xp_needed) VALUES(173070);
INSERT INTO xp_lvl (xp_needed) VALUES(175010);
INSERT INTO xp_lvl (xp_needed) VALUES(0);
INSERT INTO hrt_lvl (hs_needed) VALUES(50);
INSERT INTO hrt_lvl (hs_needed) VALUES(200);
INSERT INTO hrt_lvl (hs_needed) VALUES(450);
INSERT INTO hrt_lvl (hs_needed) VALUES(800);
INSERT INTO hrt_lvl (hs_needed) VALUES(1250);
INSERT INTO hrt_lvl (hs_needed) VALUES(1800);
INSERT INTO hrt_lvl (hs_needed) VALUES(2450);
INSERT INTO hrt_lvl (hs_needed) VALUES(3200);
INSERT INTO hrt_lvl (hs_needed) VALUES(4050);
INSERT INTO hrt_lvl (hs_needed) VALUES(5000);
INSERT INTO hrt_lvl (hs_needed) VALUES(6050);
INSERT INTO hrt_lvl (hs_needed) VALUES(7200);
INSERT INTO hrt_lvl (hs_needed) VALUES(8450);
INSERT INTO hrt_lvl (hs_needed) VALUES(9800);
INSERT INTO hrt_lvl (hs_needed) VALUES(11250);
INSERT INTO hrt_lvl (hs_needed) VALUES(12800);
INSERT INTO hrt_lvl (hs_needed) VALUES(14450);
INSERT INTO hrt_lvl (hs_needed) VALUES(16200);
INSERT INTO hrt_lvl (hs_needed) VALUES(18050);
INSERT INTO hrt_lvl (hs_needed) VALUES(20000);
INSERT INTO hrt_lvl (hs_needed) VALUES(22050);
INSERT INTO hrt_lvl (hs_needed) VALUES(24200);
INSERT INTO hrt_lvl (hs_needed) VALUES(26450);
INSERT INTO hrt_lvl (hs_needed) VALUES(28800);
INSERT INTO hrt_lvl (hs_needed) VALUES(31250);
INSERT INTO hrt_lvl (hs_needed) VALUES(33800);
INSERT INTO hrt_lvl (hs_needed) VALUES(36450);
INSERT INTO hrt_lvl (hs_needed) VALUES(39200);
INSERT INTO hrt_lvl (hs_needed) VALUES(42050);
INSERT INTO hrt_lvl (hs_needed) VALUES(45000);
INSERT INTO hrt_lvl (hs_needed) VALUES(48050);
INSERT INTO hrt_lvl (hs_needed) VALUES(51200);
INSERT INTO hrt_lvl (hs_needed) VALUES(54450);
INSERT INTO hrt_lvl (hs_needed) VALUES(57800);
INSERT INTO hrt_lvl (hs_needed) VALUES(61250);
INSERT INTO hrt_lvl (hs_needed) VALUES(64800);
INSERT INTO hrt_lvl (hs_needed) VALUES(68450);
INSERT INTO hrt_lvl (hs_needed) VALUES(72200);
INSERT INTO hrt_lvl (hs_needed) VALUES(76050);
INSERT INTO hrt_lvl (hs_needed) VALUES(80000);
INSERT INTO hrt_lvl (hs_needed) VALUES(84050);
INSERT INTO hrt_lvl (hs_needed) VALUES(88200);
INSERT INTO hrt_lvl (hs_needed) VALUES(92450);
INSERT INTO hrt_lvl (hs_needed) VALUES(96800);
INSERT INTO hrt_lvl (hs_needed) VALUES(101250);
INSERT INTO hrt_lvl (hs_needed) VALUES(105800);
INSERT INTO hrt_lvl (hs_needed) VALUES(110450);
INSERT INTO hrt_lvl (hs_needed) VALUES(115200);
INSERT INTO hrt_lvl (hs_needed) VALUES(120050);
INSERT INTO hrt_lvl (hs_needed) VALUES(0);

#filling out the text tables

INSERT INTO elements_table(element) VALUES ("fire");
INSERT INTO elements_table(element) VALUES ("water");
INSERT INTO elements_table(element) VALUES ("forest");
INSERT INTO elements_table(element) VALUES ("light");
INSERT INTO elements_table(element) VALUES ("dark");
INSERT INTO elements_table(element) VALUES ("void");

INSERT INTO roles_table(role) VALUES ("attacker");
INSERT INTO roles_table(role) VALUES ("breaker");
INSERT INTO roles_table(role) VALUES ("buffer");
INSERT INTO roles_table(role) VALUES ("debuffer");
INSERT INTO roles_table(role) VALUES ("healer");
INSERT INTO roles_table(role) VALUES ("defender");

INSERT INTO source_table(source) VALUES ("Madoka Magica");
INSERT INTO source_table(source) VALUES ("Magia Record");
INSERT INTO source_table(source) VALUES ("Kazumi Magica");
INSERT INTO source_table(source) VALUES ("Oriko Magica");
INSERT INTO source_table(source) VALUES ("Suzune Magica");
INSERT INTO source_table(source) VALUES ("Sorana Magica");
INSERT INTO source_table(source) VALUES ("Crossovers");
