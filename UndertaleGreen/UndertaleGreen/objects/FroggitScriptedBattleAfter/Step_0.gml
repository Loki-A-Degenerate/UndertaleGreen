with SoulObject {
	if point_distance(x, y, other.soulX, other.soulY) > other.moveSpeed {
		move_towards_point(other.soulX, other.soulY, other.moveSpeed);
	} else {
		other.moveSpeed = 0;
		other.finished = true;
	}
}

if finished {
	if !instance_exists(FloweyLargeTalkObject) {
		instance_create_layer(floweyX, floweyY, "Instances", FloweyLargeTalkObject);
	}
}

