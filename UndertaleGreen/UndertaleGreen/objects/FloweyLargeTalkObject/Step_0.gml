sprite_index = floweySprite;
image_speed = 0.1;

if image_index >= image_number - 1 && floweySprite == FloweyRevealHappySprite {
	floweySprite = FloweyTalkLargeSprite;
	image_speed = 0.1;
}

if floweySprite != FloweyRevealTalkSprite || floweySprite != FloweyRevealHappySprite {
	if !instance_exists(GameOverTextObjects) {
		with instance_create_layer(0, 0, "Instances", GameOverTextObjects) {
			FloweyDialogScript(0);
		}
	}
}