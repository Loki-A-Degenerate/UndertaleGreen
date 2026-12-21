if place_meeting(x, y, PlayerObject) {
	if global.selectButtonPressed && !instance_exists(MenuObject) {
		var text = FlavourTextScript(textID);
		if !instance_exists(BasicTextBox) {
			with instance_create_layer(0, 0, "Instances", BasicTextBox) {
				TextScript(text);
			}
		} else {
			if BasicTextBox.endOfText {
				if global.selectButtonPressed {
					instance_destroy(BasicTextBox);
				}
			}
		}
	}
}
