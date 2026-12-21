if distance_to_object(PlayerObject) < 4 {
	if global.selectButtonPressed && !instance_exists(MenuObject) {
		if !instance_exists(DimensionalBoxMenuObject) {
			instance_create_layer(8, 8, "Instances", DimensionalBoxMenuObject);
		}
	}
}