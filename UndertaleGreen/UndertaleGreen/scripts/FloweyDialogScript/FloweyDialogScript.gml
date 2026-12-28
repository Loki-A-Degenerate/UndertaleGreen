function FloweyDialogScript(_textID) {
	var text = "";
	switch _textID {
		case 0 :
			TextScript("Ow, that really looked like it hurt.");
			TextScript("Good thing I was here before you kicked the bucket.");
			if instance_exists(FloweyLargeTalkObject) {
				FloweyLargeTalkObject.floweySprite = FloweyTalkLargeSprite2;
			}
			TextScript("Say, it doesn't seem like you know much about fighting. Don't cha?");
			break;
		
	}
}