function InsertItemBoxScript(_item){
	for (var i = 0; i < array_length(global.dimensionalBox); i++) {
		if global.dimensionalBox[i] == undefined {
			global.dimensionalBox[i] = _item;
			break;
		}
	}
	for (var j = 0; j < array_length(global.inventory); j++) {
		if global.inventory[j] == _item {
			array_delete(global.inventory, j, 1);
			array_insert(global.inventory, 0, _item);
			array_shift(global.inventory);
			array_push(global.inventory, undefined);
			break;
		}
	}
}