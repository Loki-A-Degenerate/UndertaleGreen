function BattleTextScripts(_textID) {
	var _text = " ";
	switch _textID {
		// froggit flavour text
		case 0 : // Encounter
			_text = "Froggit attacks you!";
			break;
		case 1 : // Compliment
			_text = "Froggit didn't understand what you said.";
			break;
		case 2 : // Hide
			_text = "You tried to hide, but there wasn't anything to hide behind."
	}
}