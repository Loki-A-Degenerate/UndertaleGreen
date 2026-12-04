if place_meeting(x, y, PlayerObject) {
	if global.selectButtonPressed {
		var text = FlavourTextScript(textID);
		with instance_create_layer(0, 0, "Instances", BasicTextBox) {
			TextScript(text);
		}
	}
}