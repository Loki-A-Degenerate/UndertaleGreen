if !offeringFood {
	// Constructing each page of the item iventory
	for (var i = 0; i < array_length(global.inventory); i++) {
		var item = global.inventory[i];

	    if item == undefined {
			continue; // skip empty slots
		}

	    var page = i div 4;
	    var slot = i mod 4;

	    // create page if it doesn't exist yet
	    if page >= array_length(pages) {
	        pages[page] = array_create(4, undefined);
	    }

	    pages[page][slot] = item;
	
		//show_debug_message(i);
		//show_debug_message(item);
	}
} else {
	var index = 0;
	for (var j = 0; j < array_length(global.inventory); j++) {
		var item = undefined;
		if global.inventory[j] != undefined {
			show_debug_message(global.inventory[j]);
			if global.inventory[j].category == "food" {
				item = global.inventory[j];
			} else {
				continue;
			}
		}
		
		if item == undefined {
			continue;
		}
		
		var page = index div 4;
	    var slot = index mod 4;

	    // create page if it doesn't exist yet
	    if page >= array_length(pages) {
	        pages[page] = array_create(4, undefined);
	    }

	    pages[page][slot] = item;
		index++;
	}
}

