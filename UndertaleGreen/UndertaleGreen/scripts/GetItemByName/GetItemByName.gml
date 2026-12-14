function GetItemByName(_name) {
	switch _name {
		// Food
		case "Perfect Butterscotch Pie" :
			return global.item.food.perfectButterscotchPie;
		case "Perfect Butterscotch Slice" :
			return global.item.food.perfectButterScotchSlice;
		case "Ok Butterscotch Pie" :
			return global.item.food.OKButterscotchPie;
		case "Fly Candy" :
			return global.item.food.flyCandy;
		case "Fried Egg" :
			return global.item.food.friedEgg;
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
		// Patch
		// Ingredient
		// Key
		case "Broken Toy" :
			return global.item.key.brokenToy;
		case "Special Record" :
			return global.item.key.specialRecord;
	}
	
	return undefined;
	
}