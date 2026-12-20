function InsertItemBoxScript(_item){
	for (var i = 0; i < array_length(global.dimensionalBox); i++) {
		if global.dimensionalBox[i] == undefined {
			global.dimensionalBox[i] = _item;
		}
	}
}