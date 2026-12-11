if distance_to_object(PlayerObject) < 4 {
	if global.selectButtonPressed {
		if !instance_exists(MenuYesorNoBoxObject) {
			with instance_create_layer(0, 0, "Instances", MenuYesorNoBoxObject) {
				TextScript("It says 'take one.'\nTake a piece of candy?");
			}
		} else {
			if MenuYesorNoBoxObject.endOfText {
				if MenuYesorNoBoxObject.selected == 0 && candyCount != 0 {
					array_push(global.inventory, global.item.food.monsterCandy);
					candyCount = 0;
					instance_destroy(MenuYesorNoBoxObject);
				} else {
					instance_destroy(MenuYesorNoBoxObject);
				}				
			}
		}
		
		if !instance_exists(BasicTextBox) {
			if candyCount == 0 {
				with instance_create_layer(0, 0, "Instances", BasicTextBox) {
					TextScript("You are compelled by an overwhelming force to leave some candy for other monsters.");
				}
			}
		} else {
			instance_destroy(BasicTextBox);
		}
	}
}