/**
 * DatabaseProject.java
 * 
 * Java program that creates an SQL file that creates, updates, or queries A database.
 * Database is made to store data on playable characters in the game Madoka Magica Magia Exedra.
 * Specifically will hold tables for the characters and their upgrade costs.
 * 
 * 
 */


public class DatabaseProject {
	private String str="\n";// string will serve as the contents of our file prior to the file's creation which is handled in a different class.
	private boolean addsTables, fillsUpgradeTables, fillsTextTables, createsDatabase;
	
	public static void main (String[] args) {
		IO.println("Testing Time!");
		DatabaseProject test = new DatabaseProject();
		test.init();
		//test.createTables();
		//test.fillUpgradeTables();
		//test.fillTextTables();
		//test.addMagicalGirl("Felicia Mitsuki", "magia record");
		//test.addKioku("Ultra Great Big Hammer", "Felicia Mitsuki", 4, 5);
		//test.addKioku("LowLvFire", "Felicia Mitsuki", 1, 1);
		//test.updateKiokuLevels("Ultra Great Big Hammer", 130,10,143,24,5);
		//test.getKioku();
		//test.getPerGirlCost();
		test.getImportance();
		test.createFile();
	}
	
	public void init() // initializes all values needed to make things here work.
	{
		str = "\n";	
		addsTables = false;
		fillsUpgradeTables = false;
		fillsTextTables = false;
		createsDatabase = false;
	}
	
	
	//create methods
	
	public void createTables()
	{
		//We don't know what is in str yet so we need to add to the beginning of it and not interfere with anything after. So large portions of this section maybe backwards?
		//but first, no need to put this in the file multiple times.
		if (addsTables)
			return;
		addsTables = true;
		str = str+ "\n#creating every table in the database\n";
		String temp ="";
		
		createKiokuTable();
		createInInvTable();
		
		//creates the in_inv table
		// stores what's currently in your inventory so that queries can use that to recommend things.
		
		/*temp = 	"CREATE TABLE IF NOT EXISTS in_inv ("+
				"\nid INTEGER AUTO_INCREMENT PRIMARY KEY,"+
				"\nitem TEXT NOT NULL,"+
				"\namount INTEGER"+
				"\n);\n";*/ //So this should be the right way of doing it, but it's more complicated and needs inserts. I don't know, I'm going back and forth on this.
		
		temp = "CREATE TABLE IF NOT EXISTS in_inv ("+
			"\nid INTEGER AUTO_INCREMENT PRIMARY KEY,"+
			"\nprism_cores INTEGER,"+
			"\nprism_orbs INTEGER,"+
			"\nprism_gems INTEGER,"+
			"\nprism_stones INTEGER,"+
			"\nfire_cores INTEGER,"+
			"\nfire_orbs INTEGER,"+
			"\nfire_gems INTEGER,"+
			"\nfire_stones INTEGER,"+
			"\nwater_cores INTEGER,"+
			"\nwater_orbs INTEGER,"+
			"\nwater_gems INTEGER,"+
			"\nwater_stones INTEGER,"+
			"\nforest_cores INTEGER,"+
			"\nforest_orbs INTEGER,"+
			"\nforest_gems INTEGER,"+
			"\nforest_stones INTEGER,"+
			"\nlight_cores INTEGER,"+
			"\nlight_orbs INTEGER,"+
			"\nlight_gems INTEGER,"+
			"\nlight_stones INTEGER,"+
			"\ndark_cores INTEGER,"+
			"\ndark_orbs INTEGER,"+
			"\ndark_gems INTEGER,"+
			"\ndark_stones INTEGER,"+
			"\nvoid_cores INTEGER,"+
			"\nvoid_orbs INTEGER,"+
			"\nvoid_gems INTEGER,"+
			"\nvoid_stones INTEGER,"+
			"\ngrimoires INTEGER,"+
			"\ncodexes INTEGER,"+
			"\nscrolls INTEGER,"+
			"\nxp INTEGER,"+
			"\nheart_sand_large INTEGER,"+
			"\nheart_sand_small INTEGER"+
			"\n);\n";
		
		str = temp+"\n"+str;
		
		//creates the heartphial lvl upgrades table
		// increasing heartphial level requires gaining or spending heart sand on the character.
		//anyways I'm naming this hrt_lvl because hrt can be read as a shortening for heart and because I think it's funny.
		temp ="";
		
		temp = "CREATE TABLE IF NOT EXISTS hrt_lvl ("+
			"\nid INTEGER AUTO_INCREMENT PRIMARY KEY,"+
			"\nhs_needed INTEGER"+
			"\n);\n";
		
		str = temp+"\n"+str;
		
		//creates the XP lvl upgrades table
		// increasing xp level requires gaining or spending xp points on the character.
		temp ="";
		
		temp = "CREATE TABLE IF NOT EXISTS xp_lvl ("+
			"\nid INTEGER AUTO_INCREMENT PRIMARY KEY,"+
			"\nxp_needed INTEGER"+
			"\n);\n";
		
		str = temp+"\n"+str;
		
		// creates the book lvl upgrades table 
		// increasing skill level requires three componants: scrolls, codexes, and grimoires.
		// each row here will show what items are needed to get from this level to the next.
		temp ="";
		
		temp = "CREATE TABLE IF NOT EXISTS book_lvl ("+
			"\nid INTEGER AUTO_INCREMENT PRIMARY KEY,"+ // indistinguishable from the level itself
			"\ngrimoires INTEGER,"+
			"\ncodexes INTEGER,"+
			"\nscrolls INTEGER"+
			"\n);\n";
		
		str = temp+"\n"+str;
		
		// creates the magic lvl upgrades table
		// increasing magic lvl requires several upgrade components, including prism shard, gems, orbs, and cores, as well as elemental shards, gem, orbs, and cores.
		// each row here will show what items are needed to get from this level to the next.
		temp ="";
		
		temp = "CREATE TABLE IF NOT EXISTS mg_lvl ("+
			"\nid INTEGER AUTO_INCREMENT PRIMARY KEY,"+ // indistinguishable from the level itself
			"\nprism_cores INTEGER,"+
			"\nprism_orbs INTEGER,"+
			"\nprism_gems INTEGER,"+
			"\nprism_stones INTEGER,"+
			"\nelemental_cores INTEGER,"+
			"\nelemental_orbs INTEGER,"+
			"\nelemental_gems INTEGER,"+
			"\nelemental_stones INTEGER"+
			"\n);\n";
		
		str = temp+"\n"+str;
		
		// creates the roles_table
		//only really useful as to reduce input anomallies
		temp ="";
		
		temp = "CREATE TABLE IF NOT EXISTS roles_table ("+
			"\nid INTEGER AUTO_INCREMENT PRIMARY KEY,"+
			"\nrole TEXT NOT NULL"+
			"\n);\n";
		
		str = temp+"\n"+str;
		
		// creates the elements_table
		//only really useful as to reduce input anomallies
		temp ="";
		
		temp = "CREATE TABLE IF NOT EXISTS elements_table ("+
			"\nid INTEGER AUTO_INCREMENT PRIMARY KEY,"+
			"\nelement TEXT NOT NULL"+
			"\n);\n";
		
		str = temp+"\n"+str;
		
		createMagicalGirlTable();
		
		// creates the source_table
		//only really useful as to reduce input anomallies
		temp ="";
		
		temp = "CREATE TABLE IF NOT EXISTS source_table ("+
			"\nid INTEGER AUTO_INCREMENT PRIMARY KEY,"+
			"\nsource TEXT NOT NULL"+
			"\n);\n";
		
		str = temp+"\n"+str;
	}
	
	public void createDatabase()
	{
		createsDatabase = true; // when file gets made, it will add "use exedradata" at the top, unless this is true, then it will create database exedradata, then use it.
		init();
		str = str+ "\n#creating the entire whole database\n";
		createTables();
		fillUpgradeTables();
		fillTextTables();
	}
	//seperating some tables into their own methods so I can move them easier.
	
	private void createKiokuTable()
	{
		// creates the kiokus table
		// the characters have names, Kioku names, roles, elements, and 4-5 different forms of level
		// str = 	""+str;
		String temp ="";
		
		temp=temp+"CREATE TABLE IF NOT EXISTS kiokus ("+
			"\nid INTEGER AUTO_INCREMENT PRIMARY KEY,"+
			"\nkioku_name TEXT NOT NULL,"+
			"\nmagical_girl_id INTEGER,"+
			"\nrole_id INTEGER,"+
			"\nelement_id INTEGER,"+
			"\nmagic_level INTEGER,"+
			"\nskill_level INTEGER,"+
			"\nexperience_level INTEGER,"+
			"\nheart_phial_level INTEGER,"+
			"\nascension INTEGER,"+
			//"\nobtained_date DATE,"+ We can use the id as obtain order.
			"\nFOREIGN KEY (magical_girl_id) REFERENCES magical_girl_table(id),"+
			"\nFOREIGN KEY (role_id) REFERENCES roles_table(id),"+
			"\nFOREIGN KEY (element_id) REFERENCES elements_table(id),"+
			"\nFOREIGN KEY (magic_level) REFERENCES mg_lvl(id),"+
			"\nFOREIGN KEY (skill_level) REFERENCES book_lvl(id),"+
			"\nFOREIGN KEY (experience_level) REFERENCES xp_lvl(id),"+
			"\nFOREIGN KEY (heart_phial_level) REFERENCES hrt_lvl(id)"+
			//"\nrelease_date DATE"+ removed for simplicity
			"\n);\n";
		
		str = temp+"\n"+str;
	}
	private void createMagicalGirlTable()
	{
		//creates the magical_girl_table
		// magical girls have names and sources for the purposes of this project. I could store more data like wishes, witches, etc. but those aren't relevant here yet.
		String temp ="";
		
		temp = "CREATE TABLE IF NOT EXISTS magical_girl_table ("+
			"\nid INTEGER AUTO_INCREMENT PRIMARY KEY,"+
			"\nname TEXT NOT NULL,"+
			"\nsource_id INTEGER,"+
			"\nFOREIGN KEY (source_id) REFERENCES source_table(id)"+
			"\n);\n";
			
		str = temp+"\n"+str;
	}
	private void createInInvTable()// consider reordering in_inv to match total cost.
	{
		String temp = 
			"CREATE TABLE IF NOT EXISTS in_inv ("+
			"\nprism_cores INTEGER,"+
			"\nprism_orbs INTEGER,"+
			"\nprism_gems INTEGER,"+
			"\nprism_stones INTEGER,"+
			"\nfire_cores INTEGER,"+
			"\nfire_orbs INTEGER,"+
			"\nfire_gems INTEGER,"+
			"\nfire_stones INTEGER,"+
			"\nwater_cores INTEGER,"+
			"\nwater_orbs INTEGER,"+
			"\nwater_gems INTEGER,"+
			"\nwater_stones INTEGER,"+
			"\nforest_cores INTEGER,"+
			"\nforest_orbs INTEGER,"+
			"\nforest_gems INTEGER,"+
			"\nforest_stones INTEGER,"+
			"\nlight_cores INTEGER,"+
			"\nlight_orbs INTEGER,"+
			"\nlight_gems INTEGER,"+
			"\nlight_stones INTEGER,"+
			"\ndark_cores INTEGER,"+
			"\ndark_orbs INTEGER,"+
			"\ndark_gems INTEGER,"+
			"\ndark_stones INTEGER,"+
			"\nvoid_cores INTEGER,"+
			"\nvoid_orbs INTEGER,"+
			"\nvoid_gems INTEGER,"+
			"\nvoid_stones INTEGER,"+
			"\ngrimoires INTEGER,"+
			"\ncodexes INTEGER,"+
			"\nscrolls INTEGER,"+
			"\nxp INTEGER,"+
			"\nheart_sand_large INTEGER,"+
			"\nheart_sand_small INTEGER"+
			"\n);\n";
		
		str = temp+"\n"+str;
	}
	
	public void fillUpgradeTables()
	{
		if(fillsUpgradeTables)
			return;
		fillsUpgradeTables = true;
		
		str = str+ "\n#filling out the various upgrade tables\n";
		//we don't need to do this more than once.
		// infact, this should really just be called from createTables()
		
		fillmg_table(); //trust me this needs to be a seperate method
		
		//not actually an upgrade table, but this needs initialized
		str = str+"\nINSERT INTO in_inv VALUES (1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);\n";
		
		//fillout the book_lvl table
		// thankfully this only has 10 levels.
		// treats all kioku as 5* because That would mean putting more data in the kioku table and making more tables here.
		// most are 5* anyways so no big loss.
		String temp = "";
		
		
		for (int i=1; i<10;i++)
		{
			int scrll = (i<4)? i*10:
						(i<7)? (i-3)*20+30: (i-6)*40+80;
			int cdx = 0;
			switch(i)
			{
				case 2: cdx =3; break;
				case 3: cdx =5; break;
				case 4: cdx =9; break;
				case 5: cdx =12; break;
				case 6: cdx =18; break;
				case 7: cdx =24; break;
				case 8: cdx =36; break;
				case 9: cdx =48; break;
				default: cdx=0;
			}
			int gmr = 	(i<3)? 0:
						(i<6)? i-2:
						(i<8)? (i-5)*2 +3:
						(i==8)? 10:12;
			
			temp = 	"INSERT INTO book_lvl (scrolls, codexes, grimoires)VALUES("+
					scrll+","+
					cdx+","+
					gmr+");\n";
			str = str+ temp;
		}
		str = str+"INSERT INTO book_lvl (scrolls, codexes, grimoires)VALUES("+
					"0,0,0);\n";//empty entry at end since at max level, you don't need anymore materials,
		
		
		//fillout the xp_lvl table
		temp ="";
		int xpA =20; // amount of xp needed to go up to next level
		int xpB =10; // increase in xp needed, 
		
		for (int i=2; i<=160; i++)// change later, levels go above 100 now.
		{
			xpA += xpB;
			temp=	"INSERT INTO xp_lvl (xp_needed) VALUES("+xpA+");\n";
			str = str+temp;
			if (i<14) xpB+= ((i-1)/2%2 ==0)? 2:3; //For the first 14 levels xpB increases every level by 2 or 3, alternating every two levels after the first.
			else if (i==14) xpB =100; //suddenly jumps to 100
			else if (i<50) xpB += ((i-2)/2%2 ==0)? 2:3; // back to 2 and 3 alternating but now on a different alternation point
			else if (i ==50) xpB =300; // sudden jump to 300
			else if (i<69)xpB+=5; 
			else if (i==69) xpB= 365;// why the decrease? was 390 before this
			else if (i==70) xpB= 500; //WHY??
			else if (i<99) xpB+=10;
			else if (i==99)xpB = 800;// a little hitch in an otherwise stable pattern
			else if (i<120) xpB+=10;
			else if (i==120) xpB = 20900;// another sudden jump
			else if (i==121) xpB = 1020;// a lower amount so it doesn't increase as fast
			else if (i<125) xpB+= 20;
			else if (i==125) xpB= 11080;
			else if (i==126) xpB= 1100;
			else if (i<130) xpB+= 30;
			else if (i==130) xpB= 16190;
			else if (i==131) xpB=1210;
			else if (i<135) xpB+= 40;
			else if (i==135) xpB= 21330;
			else if (i==136) xpB= 1350;
			else if (i<140) xpB+= 50;
			else if (i==140) xpB= 1660;
			else if (i==141) xpB= 1660;
			else if (i<145) xpB-= 10; // I guess we're slowing the increase now
			else if (i==145) xpB= 1770;
			else if (i==146) xpB= 1760;
			else if (i<149) xpB-= 10;
			else if (i==149) xpB =1720;
			else if (i==150||i==151) xpB =1870;
			else if (i==152) xpB = 1850;
			else if (i<155) xpB-= 10;
			else if (i==155 || i==156) xpB =1980;
			else if (i==157) xpB-= 20;
			else if (i<160) xpB-= 10;
			else xpB=0;
		}
		str = str + "INSERT INTO xp_lvl (xp_needed) VALUES(0);\n";//end level
		//fillout the hrt_lvl table
		// theres 50 levels to these ones. unfortunately each level has it's own cost in an increasing amount. I can do something somewhat clever here.
		temp ="";
		int hrtA=0; // the thing I noticed is that the amount of heartsand needed is 100*the level you're at +50 + the hrtamount needed at the previous level.
		for (int i=2; i<=50; i++)
		{
			hrtA += ((100*(i-2))+50); //and tadaa! we have a summation.
			temp=	"INSERT INTO hrt_lvl (hs_needed) VALUES("+hrtA+");\n";
			str = str+temp;
		}
		str = str + "INSERT INTO hrt_lvl (hs_needed) VALUES(0);\n";//end level
		
	}
	
	private void fillmg_table()
	{
		String temp = "";
		
		//fillout the mg_lvl table
		//magic level currently caps out at 150 I think
		// data from https://docs.google.com/spreadsheets/d/e/2PACX-1vSmMCjLn52tBVzDa-iaHhIGxpANKJUcRiB3yqkZSSUwYmOaH5-hvxCx4xjIMDm0GOUO7pdXDHCoA8zF/pubhtml#gid=1316531278
		// But I only have data for the first 130 levels.
		// I'll have to fill out some more on my own.
		for (int i =2; i<=140;i++) // my table is one off of theirs, but I can use their numbers here by off settign the loop
		{
			int pc = 0; // prism_cores. I don't have the info on the levels that use them. will have to find that.
			int po = 	(i==60)? 1://prism_orbs, one at 59,89,110-127 two at 128,129, unknown beyond.
						(i==90)? 1:
						(i>=111 && i<129)? 1:
						(i>=129 && i<137)? 2:
						(i>=137)? 3:0;
						
			int pg = 	(i<31)? 0: //prism_gems
						(i<90)? ((i-13)/15)*5: // why couldn't this pattern just keep?
						(i<106)? 25:(i<=120)? 30:
						(i<125)? 60:
						(i<129)? 90:
						(i<134)? 120: 
						(i<137)? 160: 
						(i<139)? 180:200; 
						
			int ps =	(i==1)? 0://prism stones
						(i<30)? 50:
						(i<121)? (i-1)/30*100:
						(i<125)? 400:
						(i<129)? 500:
						(i<131)? 700:
						(i<134)? 800:
						(i<137)? 1000: 1200;
			
			//the elemental ones all are needed on the same levels. an observation I wish I made earlier
			
			int es =0;	/*(i==5||i==10||i==15)? 5:// elemental stones
						(i==20||i==25)? 10:
						(i==30|| i==33|| i==36||i==108)? 15:
						(i==39||i==42||i==45||i==66||i==72||i==78||i==84||i==90||i==96||i==102|| i==114)? 20: // at this point a switch case might have been a better idea
						(i==48||i==51||i==54)? 25: // yeah I think im going to do switch case for the other two elemental items
						(i==57||i==63||i==69)? 30:
						(i==75|| i==81||i==87)? 35:
						(i==93||i==99||i==105)? 40:
						(i==60|| i==111||i==117||i==120)? 50:0; // the data cuts off abrubptly at level120, might be worth checking it.*/
			
			int ec = 0; //data im using doesn't display the levels it's used. find out later.
			int eo=0;
			int eg =0;
			switch(i)
			{
				case 10: case 15:
				case 5: es = 5; break;
				
				case 108: eo=2; //no break
				case 25:
				case 20: es =10; break;
				
				case 33: case 36:
				case 30: es=15; break;
				
				case 102: eo=2; //no break
				case 90: case 84: case 78: case 72: case 66: eg=10; //no break
				case 42: case 45:
				case 39: es =20; break;
				
				case 51: case 54:
				case 48: es=25; eg=5; break;
				
				case 63: case 69:
				case 57: es=30; eg=10; break;
				
				case 60: eg=30;
				case 123:
				case 121: es =50; break;
				
				case 87: case 81: eo=1; //no break
				case 75: es=35; eg=15; break;
				
				case 105:
				case 99: es=40; eg=20; eo=2; break;
				
				case 117: case 120: case 122:
				case 111: es=50; eg=30; eo=3; break;
				
				case 124: es=50; eg=35; eo=3; ec=1; pc=1; break;
				
				case 128: eg+=5; ec+=1;
				case 126: eg+=40; eo+=4; ec+=1; pc-=1;// using += and -+ for more flexability
				case 127: pc+=1;
				case 125: es+=60; break;
				
				case 114: es=20; eg=10; eo=3; break;
				
				case 130: eg+=50; eo+=4; ec+=2; pc+=1;
				case 129: es+=80; break;
				
				case 133: 
				case 131: eg+=50; eo+=4; ec-=2; pc+=1;
				case 134:
				case 132: es=100; ec +=2; break;
				
				case 140: eg+=10;
				case 139: es+=40; pc+=1;
				case 138: eo+=1; ec+=3; 
				case 137: eg+=10;
				case 135: eg+=50; eo+=5; pc+=1; ec-=2;
				case 136: es+=120; ec+=2; break;
				
				default: eg=0; es=0; eo=0; pc=0;
			}
						
			temp = "INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) \nVALUES("+
					""+pc+","+//prism_cores, first 130 doesn't use them
					""+po+","+
					""+pg+","+
					""+ps+","+
					""+ec+","+
					""+eo+","+
					""+eg+","+
					""+es+
					");\n";
			str = str+temp;
		}
		
		str = str + "INSERT INTO mg_lvl (prism_cores, prism_orbs, prism_gems, prism_stones, elemental_cores, elemental_orbs, elemental_gems, elemental_stones) \nVALUES("+
					"0,0,0,0,0,0,0,0);\n"; //at max level, you don't need any more. and since these are the level the characters are at, you need an entry for max level.
	}
	
	public void fillTextTables()
	{
		if (fillsTextTables)
			return;
		fillsTextTables=true;
		
		str = str+ "\n#filling out the text tables\n";
		
		// Okay, we need to fill the sources table, the elements table, and the roles table.
		
		//first lets do elements, there's only six
		str = str+	"\nINSERT INTO elements_table(element) VALUES (\"fire\");"+
					"\nINSERT INTO elements_table(element) VALUES (\"water\");"+
					"\nINSERT INTO elements_table(element) VALUES (\"forest\");"+
					"\nINSERT INTO elements_table(element) VALUES (\"light\");"+
					"\nINSERT INTO elements_table(element) VALUES (\"dark\");"+
					"\nINSERT INTO elements_table(element) VALUES (\"void\");\n";
					
		//good, now lets do the roles
		str = str+	"\nINSERT INTO roles_table(role) VALUES (\"attacker\");"+
					"\nINSERT INTO roles_table(role) VALUES (\"breaker\");"+
					"\nINSERT INTO roles_table(role) VALUES (\"buffer\");"+
					"\nINSERT INTO roles_table(role) VALUES (\"debuffer\");"+
					"\nINSERT INTO roles_table(role) VALUES (\"healer\");"+
					"\nINSERT INTO roles_table(role) VALUES (\"defender\");\n";
					
		//and now the sources
		str = str+	"\nINSERT INTO source_table(source) VALUES (\"Madoka Magica\");"+
					"\nINSERT INTO source_table(source) VALUES (\"Magia Record\");"+
					"\nINSERT INTO source_table(source) VALUES (\"Kazumi Magica\");"+
					"\nINSERT INTO source_table(source) VALUES (\"Oriko Magica\");"+
					"\nINSERT INTO source_table(source) VALUES (\"Suzune Magica\");"+
					"\nINSERT INTO source_table(source) VALUES (\"Sorana Magica\");"+
					"\nINSERT INTO source_table(source) VALUES (\"Crossovers\");\n";		
					
		//If I decide to change in_inv's layout, I'll change it here.	
		
	}
	
	//add and update methods
	public void addKioku(String name, int mgID, int role, int element) // looked at https://www.w3schools.com/sql/sql_dates.asp to remember how dates work, only to decide not to use them.
	{
		str = str+ "\n#adding a new kioku by id\n";
		if (!name.matches("[\\w\\s]+")) // ensuring no injection by only allowing letters and spaces.
		{
			IO.println("Invalid Name");
			return;
		}
		/*if (dateYear<1000 ||dateYear>9999 || dateMonth<1 ||dateMonth>12|| dateDay<1|| dateDay>31)
		{
			IO.println("Invalid Date");
			return;
		}*/
		str = str+ "INSERT INTO kiokus (kioku_name, magical_girl_id, role_id, element_id, magic_level, skill_level, experience_level, heart_phial_level, ascension) VALUES ("+
					"\n\""+name.trim()+"\","+
					"\n"+mgID+","+
					"\n"+role+","+
					"\n"+element+","+
					"\n1,\n1,\n1,\n1,\n1"; // we assume the girl is gotten at base level. we will have an upgrade method later.
					/*"\n'"+dateYear;
		str = (dateMonth <10)?	str+"-0"+dateMonth : str+"-"+dateMonth;
		str = (dateDay <10)?	str+"-0"+dateDay+"'," : str+"-"+dateDay+"'";*/ //We don't need the date.
		str = str +"\n);\n";
	}
	public void addKioku(String name, String mgName, int role, int element) // alternative version using the magical girl names instead of id since their id may not be readily available
	{
		str = str+ "\n#adding a new kioku by name\n";
		if (!name.matches("[\\w\\s]+")) // ensuring no injection by only allowing letters and spaces.
		{
			IO.println("Invalid Name");
			return;
		}
		/*if (dateYear<1000 ||dateYear>9999 || dateMonth<1 ||dateMonth>12|| dateDay<1|| dateDay>31)
		{
			IO.println("Invalid Date");
			return;
		}*/
		str = str+ "INSERT INTO kiokus (kioku_name, magical_girl_id, role_id, element_id, magic_level, skill_level, experience_level,heart_phial_level, ascension) VALUES ("+
					"\n\""+name.trim()+"\","+
					"\n(SELECT id FROM magical_girl_table WHERE name = \""+mgName+"\"),"+
					"\n"+role+","+
					"\n"+element+","+
					"\n1,\n1,\n1,\n1,\n1";
					/*"\n'"+dateYear;
		str = (dateMonth <10)?	str+"-0"+dateMonth : str+"-"+dateMonth;
		str = (dateDay <10)?	str+"-0"+dateDay+"'," : str+"-"+dateDay+"'";*/
		str = str +"\n);\n";
	}
	
	public void addMagicalGirl(String name, int sourceID)
	{
		str = str+ "\n#adding a magical girl\n";
		if (!name.matches("[\\w\\s]+")) // ensuring no injection by only allowing letters and spaces.
		{
			IO.println("Invalid Name");
			return;
		}
		str = str+ "INSERT INTO magical_girl_table (name, source_id) VALUES("+
					"\n\""+name.trim()+"\","+
					"\n"+sourceID+"\n);\n";
	}
	public void addMagicalGirl(String name, String source)
	{
		switch(source.trim().toLowerCase())
		{
			case "madoka magica":	addMagicalGirl(name, 1); break;
			case "magia record":	addMagicalGirl(name, 2); break;
			case "kazumi magica":	addMagicalGirl(name, 3); break;
			case "oriko magica":	addMagicalGirl(name, 4); break;
			case "suzune magica":	addMagicalGirl(name, 5); break;
			case "sorana magica":	addMagicalGirl(name, 6); break;
			case "crossover":		addMagicalGirl(name, 7); break;
			default: IO.println("Source not recognized\ntry using sourceID");
		}
	}
	
	public void updateInventory(int[] itemAmounts)//consider doing more
	{
		str = str+ "\n#updating inventory\n";
		if (itemAmounts.length!= 34)
			throw new IllegalArgumentException("invalid array size");
		str = str+ 	"UPDATE in_inv SET"+
					"\nprism_cores="+itemAmounts[0]+","+
					"\nprism_orbs="+itemAmounts[1]+","+
					"\nprism_gems="+itemAmounts[2]+","+
					"\nprism_stones="+itemAmounts[3]+","+
					"\nfire_cores="+itemAmounts[4]+","+
					"\nfire_orbs="+itemAmounts[5]+","+
					"\nfire_gems="+itemAmounts[6]+","+
					"\nfire_stones="+itemAmounts[7]+","+
					"\nwater_cores="+itemAmounts[8]+","+
					"\nwater_orbs="+itemAmounts[9]+","+
					"\nwater_gems="+itemAmounts[10]+","+
					"\nwater_stones="+itemAmounts[11]+","+
					"\nforest_cores="+itemAmounts[12]+","+
					"\nforest_orbs="+itemAmounts[13]+","+
					"\nforest_gems="+itemAmounts[14]+","+
					"\nforest_stones="+itemAmounts[15]+","+
					"\nlight_cores="+itemAmounts[16]+","+
					"\nlight_orbs="+itemAmounts[17]+","+
					"\nlight_gems="+itemAmounts[18]+","+
					"\nlight_stones="+itemAmounts[19]+","+
					"\ndark_cores="+itemAmounts[20]+","+
					"\ndark_orbs="+itemAmounts[21]+","+
					"\ndark_gems="+itemAmounts[22]+","+
					"\ndark_stones="+itemAmounts[23]+","+
					"\nvoid_cores="+itemAmounts[24]+","+
					"\nvoid_orbs="+itemAmounts[25]+","+
					"\nvoid_gems="+itemAmounts[26]+","+
					"\nvoid_stones="+itemAmounts[27]+","+
					"\ngrimoires="+itemAmounts[28]+","+
					"\ncodexes="+itemAmounts[29]+","+
					"\nscrolls="+itemAmounts[30]+","+
					"\nxp="+itemAmounts[31]+","+
					"\nheart_sand_large="+itemAmounts[32]+","+
					"\nheart_sand_small="+itemAmounts[33]+";\n";
	}
	
	public void updateKiokuLevels(int kioku_id, int mg, int book, int xp, int hrt, int asc)
	{
		str = str+ "\n#updating the levels of a kioku by id\n";
		String update = 
		"UPDATE kiokus SET"+
		"\nmagic_level ="+mg+","+
		"\nskill_level ="+book+","+
		"\nexperience_level ="+xp+","+
		"\nheart_phial_level ="+hrt+","+
		"\nascension ="+asc+
		"\nWHERE id="+kioku_id+";";
		
		str= str+update;
	}
	public void updateKiokuLevels(String name, int mg, int book, int xp, int hrt, int asc)
	{
		str = str+ "\n#updating the levels of a kioku by name\n";
		if (!name.matches("[\\w\\s]+"))
		{
			IO.println("invalid name");
			return;
		}
		String update = 
		"UPDATE kiokus SET"+
		"\nmagic_level ="+mg+","+
		"\nskill_level ="+book+","+
		"\nexperience_level ="+xp+","+
		"\nheart_phial_level ="+hrt+","+
		"\nascension ="+asc+
		"\nWHERE id=("+
			"\n\tSELECT kioku_id FROM("+ 
				"\n\t\tSELECT id as kioku_id"+
				"\n\t\tFROM kiokus as temp"+ 
				"\n\t\tWHERE temp.kioku_name =\""+name.trim()+"\""+
				"\n\t\t) as temp_table"+
			"\n\t);";
		//So this all is messy. appearently UPDATE doesn't like subqueries or WITH statements that mess with the same table as it.
		//looked at https://www.baeldung.com/sql/subquery-update-rows to find a solution to this.
		str= str+update;
	}
	//query methods
	
	public void getKioku()
	{
		str = str+ "\n#data for all kiokus\n";
		String query =
		"SELECT kiokus.kioku_name, name, source, role, element, magic_level, skill_level, experience_level, heart_phial_level, ascension"+
		"\nFROM kiokus"+
		"\nINNER JOIN magical_girl_table on magical_girl_id = magical_girl_table.id"+
		"\nINNER JOIN source_table on  source_id = source_table.id"+
		"\nINNER JOIN roles_table on role_id = roles_table.id"+
		"\nINNER JOIN elements_table on element_id = elements_table.id;";
		
		str = str+query;
	}
	public void getPerGirlCost()
	{
		str = str+ "\n#total cost per girl\n";
		String query =
		"\nWITH mg_cost AS("+
			"\n\tSELECT kiokus.id,"+ 
				"\n\t\tSUM(prism_cores) AS prism_cores,"+
				"\n\t\tSUM(prism_orbs)AS prism_orbs,"+
				"\n\t\tSUM(prism_gems)AS prism_gems,"+
				"\n\t\tSUM(prism_stones)AS prism_stones,"+
				"\n\t\tSUM(elemental_cores)AS elemental_cores,"+
				"\n\t\tSUM(elemental_orbs)AS elemental_orbs,"+
				"\n\t\tSUM(elemental_gems)AS elemental_gems,"+
				"\n\t\tSUM(elemental_stones)AS elemental_stones"+
			"\n\tFROM kiokus"+
			"\n\tINNER JOIN"+
				"\n\t\tmagical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id"+
			"\n\tINNER JOIN "+
				"\n\t\tmg_lvl ON mg_lvl.id >= magic_level #AND mg_lvl.id <=130 good to know"+
			"\n\tGROUP BY kiokus.id"+
		"\n), book_cost AS("+
			"\n\tSELECT kiokus.id,"+ 
				"\n\t\tSUM(grimoires) AS grimoires,"+
				"\n\t\tSUM(codexes) AS codexes,"+
				"\n\t\tSUM(scrolls) AS scrolls"+
			"\n\tFROM kiokus"+
			"\n\tINNER JOIN"+
				"\n\t\tmagical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id"+
			"\n\tINNER JOIN "+
				"\n\t\tbook_lvl ON book_lvl.id >= skill_level"+
			"\n\tGROUP BY kiokus.id"+
		"\n), xp_cost AS("+
			"\n\tSELECT kiokus.id, "+
				"\n\t\tSUM(xp_needed) AS xp"+
			"\n\tFROM kiokus"+
			"\n\tINNER JOIN"+
				"\n\t\tmagical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id"+
			"\n\tINNER JOIN "+
				"\n\t\txp_lvl ON xp_lvl.id >= experience_level"+
			"\n\tGROUP BY kiokus.id"+
		"\n), heart_cost AS("+
			"\n\tSELECT kiokus.id, "+
				"\n\t\tSUM(hs_needed) AS heart_sand"+
			"\n\tFROM kiokus"+
			"\n\tINNER JOIN"+
				"\n\t\tmagical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id"+
			"\n\tINNER JOIN "+
				"\n\t\thrt_lvl ON hrt_lvl.id >= heart_phial_level"+
			"\n\tGROUP BY kiokus.id"+
		"\n)"+
		"\nSELECT kiokus.id, "+
			"\n\tkioku_name, "+
			"\n\tmagical_girl_table.name,"+
			"\n\telements_table.element,"+
			"\n\troles_table.role,"+
			"\n\tmg_cost.prism_cores AS prism_cores,"+
			"\n\tmg_cost.prism_orbs AS prism_orbs,"+
			"\n\tmg_cost.prism_gems AS prism_gems,"+
			"\n\tmg_cost.prism_stones AS prism_stones,"+
			"\n\tmg_cost.elemental_cores AS elemental_cores,"+
			"\n\tmg_cost.elemental_orbs AS elemental_orbs,"+
			"\n\tmg_cost.elemental_gems AS elemental_gems,"+
			"\n\tmg_cost.elemental_stones AS elemental_stones,"+
			"\n\tbook_cost.grimoires AS grimoires,"+
			"\n\tbook_cost.codexes AS codexes,"+
			"\n\tbook_cost.scrolls AS scrolls,"+
			"\n\txp_cost.xp AS xp,"+
			"\n\theart_cost.heart_sand"+
		"\nFROM kiokus"+
		"\nINNER JOIN magical_girl_table ON magical_girl_table.id = kiokus.magical_girl_id"+
		"\nINNER JOIN elements_table ON elements_table.id = kiokus.element_id"+
		"\nINNER JOIN roles_table ON roles_table.id = kiokus.role_id"+
		"\nINNER JOIN mg_cost ON mg_cost.id = kiokus.id"+
		"\nINNER JOIN book_cost ON book_cost.id = kiokus.id"+
		"\nINNER JOIN xp_cost ON xp_cost.id = kiokus.id"+
		"\nINNER JOIN heart_cost ON heart_cost.id = kiokus.id";
		
		str = str+query;
	}
	public void getTotalCost()
	{
		str= str+"\n#getting total cost to level all kioku to max\n";
		str = str+"\nWITH per_girl_cost AS(";
		getPerGirlCost();
		str = str+
			"\n)"+
			"\nSELECT "+
				"\n\tmin(id) as id,"+
				"\n\t(SUM(prism_cores))AS prism_cores,"+
				"\n\t(SUM(prism_orbs))AS prism_orbs,"+
				"\n\t(SUM(prism_gems))AS prism_gems,"+
				"\n\t(SUM(prism_stones))AS prism_stones,"+
				"\n\t(SELECT SUM(elemental_cores) FROM per_girl_cost WHERE element =\"fire\") AS fire_cores,"+
				"\n\t(SELECT SUM(elemental_cores) FROM per_girl_cost WHERE element =\"water\")AS water_cores,"+
				"\n\t(SELECT SUM(elemental_cores) FROM per_girl_cost WHERE element =\"forest\")AS forest_cores,"+
				"\n\t(SELECT SUM(elemental_cores) FROM per_girl_cost WHERE element =\"light\")AS light_cores,"+
				"\n\t(SELECT SUM(elemental_cores) FROM per_girl_cost WHERE element =\"dark\")AS dark_cores,"+
				"\n\t(SELECT SUM(elemental_cores) FROM per_girl_cost WHERE element =\"void\")AS void_cores,"+
				"\n\t(SELECT SUM(elemental_orbs) FROM per_girl_cost WHERE element =\"fire\") AS fire_orbs,"+
				"\n\t(SELECT SUM(elemental_orbs) FROM per_girl_cost WHERE element =\"water\")AS water_orbs,"+
				"\n\t(SELECT SUM(elemental_orbs) FROM per_girl_cost WHERE element =\"forest\")AS forest_orbs,"+
				"\n\t(SELECT SUM(elemental_orbs) FROM per_girl_cost WHERE element =\"light\")AS light_orbs,"+
				"\n\t(SELECT SUM(elemental_orbs) FROM per_girl_cost WHERE element =\"dark\")AS dark_orbs,"+
				"\n\t(SELECT SUM(elemental_orbs) FROM per_girl_cost WHERE element =\"void\")AS void_orbs,"+
				"\n\t(SELECT SUM(elemental_gems) FROM per_girl_cost WHERE element =\"fire\") AS fire_gems,"+
				"\n\t(SELECT SUM(elemental_gems) FROM per_girl_cost WHERE element =\"water\")AS water_gems,"+
				"\n\t(SELECT SUM(elemental_gems) FROM per_girl_cost WHERE element =\"forest\")AS forest_gems,"+
				"\n\t(SELECT SUM(elemental_gems) FROM per_girl_cost WHERE element =\"light\")AS light_gems,"+
				"\n\t(SELECT SUM(elemental_gems) FROM per_girl_cost WHERE element =\"dark\")AS dark_gems,"+
				"\n\t(SELECT SUM(elemental_gems) FROM per_girl_cost WHERE element =\"void\")AS void_gems,"+
				"\n\t(SELECT SUM(elemental_stones) FROM per_girl_cost WHERE element =\"fire\") AS fire_stones,"+
				"\n\t(SELECT SUM(elemental_stones) FROM per_girl_cost WHERE element =\"water\")AS water_stones,"+
				"\n\t(SELECT SUM(elemental_stones) FROM per_girl_cost WHERE element =\"forest\")AS forest_stones,"+
				"\n\t(SELECT SUM(elemental_stones) FROM per_girl_cost WHERE element =\"light\")AS light_stones,"+
				"\n\t(SELECT SUM(elemental_stones) FROM per_girl_cost WHERE element =\"dark\")AS dark_stones,"+
				"\n\t(SELECT SUM(elemental_stones) FROM per_girl_cost WHERE element =\"void\")AS void_stones,"+
				"\n\t(SUM(grimoires))AS grimoires,"+
				"\n\t(SUM(codexes))AS codexes,"+
				"\n\t(SUM(scrolls))AS scrolls,"+
				"\n\t(SUM(xp))AS xp,"+
				"\n\t(SUM(heart_sand))AS heart_sand"+
			"\nFROM per_girl_cost";// no semicolon so it can be put in total importance
	}
	private void getTotalImportance()//finished, used for getImportance
	{
		str = str+"\n#getting importance of getting each material\n";
		str = str+"WITH total_cost AS(\n";
		getTotalCost();
		str=str+"\n)"+
			"\nSELECT"+
				"\n\t1 as id,"+
				"\n\t#prism"+
				"\n\tround(total_cost.prism_cores/(in_inv.prism_cores+1),2) as prism_cores,"+
				"\n\tround(total_cost.prism_orbs/(in_inv.prism_orbs+1),2) as prism_orbs,"+
				"\n\tround(total_cost.prism_gems/(in_inv.prism_gems+1),2) as prism_gems,"+
				"\n\tround(total_cost.prism_stones/(in_inv.prism_stones+1),2) as prism_stones,"+
				"\n\t#fire"+
				"\n\tround(total_cost.fire_cores/(in_inv.fire_cores+1),2) as fire_cores,"+
				"\n\tround(total_cost.fire_orbs/(in_inv.fire_orbs+1),2) as fire_orbs,"+
				"\n\tround(total_cost.fire_gems/(in_inv.fire_gems+1),2) as fire_gems,"+
				"\n\tround(total_cost.fire_stones/(in_inv.fire_stones+1),2) as fire_stones,"+
				"\n\t#water"+
				"\n\tround(total_cost.water_cores/(in_inv.water_cores+1),2) as water_cores,"+
				"\n\tround(total_cost.water_orbs/(in_inv.water_orbs+1),2) as water_orbs,"+
				"\n\tround(total_cost.water_gems/(in_inv.water_gems+1),2) as water_gems,"+
				"\n\tround(total_cost.water_stones/(in_inv.water_stones+1),2) as water_stones,"+
				"\n\t#forest"+
				"\n\tround(total_cost.forest_cores/(in_inv.forest_cores+1),2) as forest_cores,"+
				"\n\tround(total_cost.forest_orbs/(in_inv.forest_orbs+1),2) as forest_orbs,"+
				"\n\tround(total_cost.forest_gems/(in_inv.forest_gems+1),2) as forest_gems,"+
				"\n\tround(total_cost.forest_stones/(in_inv.forest_stones+1),2) as forest_stones,"+
				"\n\t#light"+
				"\n\tround(total_cost.light_cores/(in_inv.light_cores+1),2) as light_cores,"+
				"\n\tround(total_cost.light_orbs/(in_inv.light_orbs+1),2) as light_orbs,"+
				"\n\tround(total_cost.light_gems/(in_inv.light_gems+1),2) as light_gems,"+
				"\n\tround(total_cost.light_stones/(in_inv.light_stones+1),2) as light_stones,"+
				"\n\t#dark"+
				"\n\tround(total_cost.dark_cores/(in_inv.dark_cores+1),2) as dark_cores,"+
				"\n\tround(total_cost.dark_orbs/(in_inv.dark_orbs+1),2) as dark_orbs,"+
				"\n\tround(total_cost.dark_gems/(in_inv.dark_gems+1),2) as dark_gems,"+
				"\n\tround(total_cost.dark_stones/(in_inv.dark_stones+1),2) as dark_stones,"+
				"\n\t#void"+
				"\n\tround(total_cost.void_cores/(in_inv.void_cores+1),2) as void_cores,"+
				"\n\tround(total_cost.void_orbs/(in_inv.void_orbs+1),2) as void_orbs,"+
				"\n\tround(total_cost.void_gems/(in_inv.void_gems+1),2) as void_gems,"+
				"\n\tround(total_cost.void_stones/(in_inv.void_stones+1),2) as void_stones,"+
				"\n\t#books"+
				"\n\tround(total_cost.grimoires/(in_inv.grimoires+1),2) as grimoires,"+
				"\n\tround(total_cost.codexes/(in_inv.codexes+1),2) as codexes,"+
				"\n\tround(total_cost.scrolls/(in_inv.scrolls+1),2) as scrolls,"+
				"\n\t#xp"+
				"\n\tround(total_cost.xp/(in_inv.xp+1),2) as xp,"+
				"\n\t#heart sand"+
				"\n\tround(total_cost.heart_sand/(in_inv.heart_sand_large*10000+in_inv.heart_sand_small*100+1),2) as heart_sand"+
			"\nFROM total_cost"+
			"\nInner join in_inv ON in_inv.id = total_cost.id";// again, no semicolon so it can be used in get importance
	}
	
	private void getImportance()//unpivoted and ordered
	{
		str = str+"\nWITH importance_row AS(\n";
		getTotalImportance();
		str = str+
			"\n)# this next section is just to unpivot and order the data."+
			"\nSELECT x.* #used https://stackoverflow.com/questions/15184381/mysql-how-to-unpivot-columns-to-rows to learn how to unpivot"+
			"\nFROM importance_row"+
			"\ncross join lateral (values"+
				"\n\trow(\"prism_cores\",prism_cores),"+
				"\n\trow(\"prism_orbs\",prism_orbs),"+
				"\n\trow(\"prism_gems\",prism_gems),"+
				"\n\trow(\"prism_stones\",prism_stones),"+
				"\n\t#fire"+
				"\n\trow(\"fire_cores\",fire_cores),"+
				"\n\trow(\"fire_orbs\",fire_orbs),"+
				"\n\trow(\"fire_gems\",fire_gems),"+
				"\n\trow(\"fire_stones\",fire_stones),"+
				"\n\t#water"+
				"\n\trow(\"water_cores\",water_cores),"+
				"\n\trow(\"water_orbs\",water_orbs),"+
				"\n\trow(\"water_gems\",water_gems),"+
				"\n\trow(\"water_stones\",water_stones),"+
				"\n\t#forest"+
				"\n\trow(\"forest_cores\",forest_cores),"+
				"\n\trow(\"forest_orbs\",forest_orbs),"+
				"\n\trow(\"forest_gems\",forest_gems),"+
				"\n\trow(\"forest_stones\",forest_stones),"+
				"\n\t#light"+
				"\n\trow(\"light_cores\",light_cores),"+
				"\n\trow(\"light_orbs\",light_orbs),"+
				"\n\trow(\"light_gems\",light_gems),"+
				"\n\trow(\"light_stones\",light_stones),"+
				"\n\t#dark"+
				"\n\trow(\"dark_cores\",dark_cores),"+
				"\n\trow(\"dark_orbs\",dark_orbs),"+
				"\n\trow(\"dark_gems\",dark_gems),"+
				"\n\trow(\"dark_stones\",dark_stones),"+
				"\n\t#void"+
				"\n\trow(\"void_cores\",void_cores),"+
				"\n\trow(\"void_orbs\",void_orbs),"+
				"\n\trow(\"void_gems\",void_gems),"+
				"\n\trow(\"void_stones\",void_stones),"+
				"\n\t#books"+
				"\n\trow(\"grimoires\",grimoires),"+
				"\n\trow(\"codexes\",codexes),"+
				"\n\trow(\"scrolls\",scrolls),"+
				"\n\t#xp and heartsand"+
				"\n\trow(\"xp\",xp),"+
				"\n\trow(\"heart_sand\",heart_sand)"+
			"\n) AS x(item,importance)"+
			"\norder by importance desc";
	}
	
	/* Sometimes you need to accept you cant do everything and narrow your scope.
	private void getAttainableCost(int playerLvl)//removed from project
	{}
	private void getAttainableImportance(int playerLvl)//removed from project
	{}
	private void getAvgImportance(int playerLvl)//removed from project
	{}
	*/
	
	//file methods
	
	public void createFile()
	{
		if(createsDatabase)
			str = "create database exedradata;\nuse exedradata;\n\n"+str;
		else
			str = "use exedradata;\n\n"+str;
		StringToSQL.createSQL("ExedraSQL", str);
	}
	
	public void clearFile()
	{
		init();
	}
}

