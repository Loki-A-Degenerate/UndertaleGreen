function Froggit() : Monster( // scripted froggit
	"Froggit",
	FroggitBodySprite,
	100,
	100,
	100,
	
	0,
	0
) constructor {
	check = "Life is difficult for this enemy.";
	acts = ["Check", "Offer", "Compliment", "Cower"];
	encounterText = "Froggit attacks you!";
	array_insert(spareFood, 0, global.item.food.flyCandy);
	
	flavourText = [
		BattleTextScripts(0)	
	];
	positionX = 223;
	positionY = 199;
	
	static PerformAct = function(_act) {
		switch _act {
			case "Check" :
				
				return "FROGGIT - ATK 4 DEF 4\n" + check;
			case "Offer" :
				with instance_create_layer(0, 0, "BattleInstances", BattleItemBoxObject) {
					offeringFood = true;
				}
			case "Compliment" :
				return "Froggit didn't understand what you said.";
			case "Cower" :
				return "You tried to hide, but there wasn't anything to hide behind.";
		}
		return "";
	}
	
	static PickAttack = function() {
		return FrogJumpAttack; // I know there's only one.
	}
}