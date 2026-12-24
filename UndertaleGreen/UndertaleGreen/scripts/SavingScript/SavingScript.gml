function SavingScript()
{
	ini_open("UndertaleGreenSave.ini");
	ini_write_real("Save1", "room", room);
	ini_write_string("Save1", "locale", PlayerObject.locale);
	ini_write_real("Save1", "x", PlayerObject.x);
	ini_write_real("Save1", "y", PlayerObject.y);
	ini_write_real("Save1", "facing", PlayerObject.sprite_index);
	ini_write_real("Save1", "timer", CameraObject.timer);
	
	ini_write_string("Player", "name", global.playerName);
	ini_write_real("Player", "LV", global.lv);
	ini_write_real("Player", "exp", global.exp);
	ini_write_real("Player", "hp", global.hp);
	ini_write_real("Player", "maxHp", global.maxHp);
	ini_write_real("Player", "at", global.at);
	ini_write_real("Player", "df", global.df);
	ini_write_real("Player", "gold", global.gold);
	ini_write_string("Player", "weapon", global.weapon[0].name);
	ini_write_string("Player", "armour", global.armour[0].name);
	ini_write_string("Player", "patch", global.patch[0].name);
	
	var json_puzzle = json_stringify(global.puzzleSolved);
	ini_write_string("Puzzle", "solved", json_puzzle);	
	
	var inventoryData = "";
	for (var i = 0; i < array_length(global.inventory); i++) {
		var itemName = "~";
		if !is_undefined(global.inventory[i]) {
		    itemName = global.inventory[i].name;
		}
		if i > 0 {
			inventoryData += "|";
		}
		inventoryData += itemName;
	}

	ini_write_string("Player", "inventory", inventoryData);
	
	var boxData = "";
	for (var j = 0; j < array_length(global.dimensionalBox); j++) {
		var itemName = "~";
		if !is_undefined(global.dimensionalBox[j]) {
			itemName = global.dimensionalBox[j].name;
		}
		if j > 0 {
			boxData += "|";
		}
		boxData += itemName;
	}
	
	ini_write_string("Box", "dimensionalBox", boxData);
	
	ini_close();	
}