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
show_debug_message(min(array_length(inventory), 16));

for (var i = 0; i < min(array_length(inventory), 16); i++)
{
    if (inventory[i] != "~" && inventory[i] != "")
    {
        global.inventory[i] = GetItemByName(inventory[i]);
    }
	show_debug_message(i);
	show_debug_message(inventory[i]);
	show_debug_message(global.inventory[i]);
}
//var inventory = json_parse(jsonInventory);
//global.inventory = array_create(array_length(inventory), undefined);
//for (var i = 0; i < array_length(inventory); i++) {
//    if (inventory[i] != "") {
//        global.inventory[i] = GetItemByName(inventory[i]);
//    }
//}
var puzzles = ini_read_string("Puzzle", "solved", array_create(100, false));
show_debug_message(puzzles);
global.puzzleSolved = json_parse(puzzles);
	
ini_close();
