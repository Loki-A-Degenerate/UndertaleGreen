function InsertItemInventoryScript(_item){
	for (var i = 0; i < array_length(global.inventory); i++) {
		if global.inventory[i] == undefined {
			global.inventory[i] = _item;
			break;
		}
	}
	for (var j = 0; j < array_length(global.dimensionalBox); j++) {
		if global.dimensionalBox[j] == _item {
			array_delete(global.dimensionalBox, j, 1);
			array_insert(global.dimensionalBox, 0, _item);
			array_shift(global.dimensionalBox);
			array_push(global.dimensionalBox, undefined);
			break;
		}
	}
}