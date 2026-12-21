function FlavourTextScript(_textID){ // Sign and object interactions
	var _text = " ";
	switch _textID {
		case 0 :
			_text = "Only the fearless may proceed.\nBrave ones, foolish ones.\nBoth walk not the middle road.";
			break;
		case 1 :
			_text = chr(34)+"\Press [Z] to read signs!"+chr(34);
			break;
		case 2 :
			_text = "Stay on the path.";
			break;
		case 3 :
			_text = "This switch doesn't even work...";
			break;
		case 4 :
			_text = "The western room is the eastern room's blueprint."
			break;
		default:
			_text = "No text inputed, please do so";
			break;
	}
	return _text;
}