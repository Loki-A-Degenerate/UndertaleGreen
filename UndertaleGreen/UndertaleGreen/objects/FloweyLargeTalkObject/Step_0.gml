sprite_index = floweySprite;
image_speed = talkSpeed;

if floweySprite == FloweyRevealTalkSprite || floweySprite == FloweyRevealHappySprite {
	if image_index >= image_number - 1 {
		floweySprite = FloweyTalkLargeSprite;
		talkSpeed = 0.2;
	}
}



if floweySprite != FloweyRevealTalkSprite && floweySprite != FloweyRevealHappySprite {
	if !instance_exists(GameOverTextObjects) && !instance_exists(BattleTutorialObject) {
		with instance_create_layer(0, 0, "Instances", GameOverTextObjects) {
			FloweyDialogScript(other.textID);
		}
	}
}

with GameOverTextObjects {
	if textIndex >= textLength[page] {
		other.talkSpeed = 0;
		other.image_index = 0;
	} else {
		other.talkSpeed = 0.2;
	}
	
	if page == 2 {
		other.floweySprite = FloweyTalkLargeSprite2;
	} else if page == 3 {
		other.floweySprite = FloweyTalkLargeSprite;
	}
	
	if page == 4 {
		other.floweySprite = FloweyWinkLargeSprite;
		if !instance_exists(FloweySparkleObject) {
			instance_create_layer(other.x + 70, other.y + 10, "Instances", FloweySparkleObject);
		}
		if !instance_exists(BattleTutorialObject) && !other.noSparkle {
			instance_create_layer(0, 0, "Instances", BattleTutorialObject);
			other.textID++;
			other.floweySprite = FloweyTalkLargeSprite2
			instance_destroy();
		}

	}
}

if instance_exists(BattleTutorialObject) {
	if !instance_exists(SpeechBubbleObject) {
		with instance_create_layer(x + 80, y, "Instances", SpeechBubbleObject) {
			FloweyDialogScript(other.textID);
			textSound = FloweyTalk;
		}
	}
}

with SpeechBubbleObject {
	if textIndex >= textLength[page] {
		other.talkSpeed = 0;
		other.image_index = 0;
	} else {
		other.talkSpeed = 0.2;
	}
	
	if page == 2 {
		other.floweySprite = FloweyTalkLargeSprite2;
		if global.selectButtonPressed {
			global.hp = global.maxHp;
			audio_play_sound(Heal, 0, false);
		}
	} else if page == 3 {
		other.floweySprite = FloweyTalkLargeSprite;
	} else if page == 5 {
		other.floweySprite = FloweyTalkLargeSideSprite;
	} else if page == 6 {
		other.floweySprite = FloweyTalkLargeSprite;
	}
	
	if page == 9 {
		
	}
}