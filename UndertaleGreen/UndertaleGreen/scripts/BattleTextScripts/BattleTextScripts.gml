function BattleTextScripts(_textID) {
	var _text = " ";
	switch _textID {
		// froggit flavour text
		case 0 :
			_text = "Wait you survived that?";
			break;
		
		case 1 :
			_text = "";
			break;
		case 2 :
			_text = ""
			break;
			
		default :
			_text = "The developer forgot to put text here because they suck at game development."
			break;
	}
	return _text;
}