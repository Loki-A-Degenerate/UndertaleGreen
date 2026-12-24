ini_open("UndertaleGreenSave.ini");

locale = ini_read_string("Save1", "locale", "Menu");
switch locale {
	case "Ruins":
		saveScreen = SampleSaveScreen;
		break;
	case "Somewhere":
		saveScreen = SampleSaveScreen2;
		break;
}

localRoom =  ini_read_real("Save1", "room", 0);
playerX = ini_read_real("Save1", "x", 0);
playerY = ini_read_real("Save1", "y", 0);
time = ini_read_real("Save1", "timer", 0);
face = ini_read_real("Save1", "facing", 29);

global.playerName = ini_read_string("Player", "name", "Sunny");
global.lv = ini_read_real("Player", "LV", 1);
global.exp = ini_read_real("Player", "exp", 0);
global.hp = ini_read_real("Player", "hp", 5);
global.maxHp = ini_read_real("Player", "maxHp", 20);
global.at = ini_read_real("Player", "at", 0);
global.df = ini_read_real("Player", "df", 0);
global.gold = ini_read_real("Player", "gold", 0);
	
var inventoryData = ini_read_string("Player", "inventory", "");
var inventory = string_split(inventoryData, "|");

global.inventory = array_create(16, undefined);

for (var i = 0; i < min(array_length(inventory), 16); i++) {
    if inventory[i] != "~" && inventory[i] != "" {
        global.inventory[i] = GetItemByName(inventory[i]);
    }
}

var puzzles = ini_read_string("Puzzle", "solved", array_create(100, false));
global.puzzleSolved = json_parse(puzzles);

var boxData = ini_read_string("Box", "dimensionalBox", "");
var box = string_split(boxData, "|");

global.dimensionalBox = array_create(32, undefined);

for (var j = 0; j < min(array_length(box), 32); j++) {
	if box[j] != "~" && box[j] != "" {
		global.dimensionalBox[j] = GetItemByName(box[j]);
	}
}

var weapon = ini_read_string("Player", "weapon", "");
var armour = ini_read_string("Player", "armour", "");
var patch = ini_read_string("Player", "patch", "");

global.weapon[0] = GetItemByName(weapon);
global.armour[0] = GetItemByName(armour);
global.patch[0] = GetItemByName(patch);
	
ini_close();
