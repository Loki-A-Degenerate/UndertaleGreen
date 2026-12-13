function GetItemByName(_name) {
	switch _name {
		// food
		case "Perfect Butterscotch Pie" :
			return global.item.food.perfectButterscotchPie;
		case "Ok Butterscotch Pie" :
			return global.item.food.OKButterscotchPie;
		// Weapon
		case "Rusted Pan" :
			return global.item.weapon.fryingPan;
		case "Chared Frying Pan" :
			return global.item.weapon.charedFryingPan;
		// Armour
		case "Old Apron" :
			return global.item.armour.simpleApron;
		case "New Apron" :
			return global.item.armour.newApron;
		
		// key
		case "Broken Toy" :
			return global.item.key.brokenToy;
		case "Special Record" :
			return global.item.key.specialRecord;
	}
}