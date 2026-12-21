if distance_to_object(PlayerObject) < 4 {
	if global.selectButtonPressed && !instance_exists(MenuObject) {
		//show_debug_message(candyCount);
		if !instance_exists(MenuYesorNoBoxObject) && candyCount != 0 {
			with instance_create_layer(0, 0, "Instances", MenuYesorNoBoxObject) {
				TextScript("It says 'take one.'\nTake a piece of candy?");
			}
		} 
		if instance_exists(MenuYesorNoBoxObject) {
			if MenuYesorNoBoxObject.endOfText {
				if MenuYesorNoBoxObject.selected == 0 && candyCount != 0 {
					ItemHandlerScript(global.item.food.monsterCandy, "ADD");
					instance_destroy(MenuYesorNoBoxObject);
					candyCount = 0;
					if !instance_exists(BasicTextBox) {
						audio_play_sound(Heal, 0, false);
						with instance_create_layer(0, 0, "Instances", BasicTextBox) {
							TextScript("You got monster candy!");
						}
					} else {
						if BasicTextBox.endOfText {
							instance_destroy(BasicTextBox);
						}
					}
					exit;
				} else {
					instance_destroy(MenuYesorNoBoxObject);
				}				
			}
		}
		
		if candyCount == 0 {
			if !instance_exists(BasicTextBox) {
				with instance_create_layer(0, 0, "Instances", BasicTextBox) {
					TextScript("You are compelled by an overwhelming force to leave some candy for other monsters.");
				}
			} else {
				if BasicTextBox.endOfText {
					instance_destroy(BasicTextBox);
				}
			}
		} 
	}
}
