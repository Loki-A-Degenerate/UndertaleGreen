var delay = 30;
delay--;

while attackCount > 0 {
	if delay <= 0 {
	instance_create_layer(boxLeftX + boxWidth - 14, boxTopY + 6, "BattleInstances", PlaceHolderAttObj);
	attackCount--;
	delay = 30;
	}
	delay--;

}
show_debug_message(delay);