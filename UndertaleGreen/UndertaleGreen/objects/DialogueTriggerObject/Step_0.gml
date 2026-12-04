if place_meeting(x, y, PlayerObject) {
	if global.selectButtonPressed {
		var text = FlavourTextScript(textID);
		if !instance_exists(BasicTextBox) {
			with instance_create_layer(0, 0, "Instances", BasicTextBox) {
				TextScript(text);
			}
		} else {
			if BasicTextBox.endOfText {
				if global.selectButtonPressed {
					show_debug_message("deleting text box?");
					instance_destroy(BasicTextBox);
				}
			}
		}
	}
}
