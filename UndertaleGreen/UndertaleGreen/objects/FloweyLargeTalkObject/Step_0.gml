sprite_index = floweySprite;
image_speed = talkSpeed;

if floweySprite == FloweyRevealTalkSprite || floweySprite == FloweyRevealHappySprite {
	if image_index >= image_number - 1 {
		floweySprite = FloweyTalkLargeSprite;
		talkSpeed = 0.2;
	}
}



if floweySprite != FloweyRevealTalkSprite && floweySprite != FloweyRevealHappySprite {
	if !instance_exists(GameOverTextObjects) {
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
			other.noSparkle = true;
		}
		instance_destroy();
	}
}