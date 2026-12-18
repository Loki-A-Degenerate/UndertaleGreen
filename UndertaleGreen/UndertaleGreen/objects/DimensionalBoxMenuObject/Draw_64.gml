draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
var xx = 8;
var yy = 8;
draw_sprite(DimensionalBoxMenuSprite, -1, xx, yy);
draw_sprite_ext(DimensionalBoxDividerSprite, -1, xx + 148, yy + 39, 0.5, 0.5, 0, c_white, 1);

var tempInventory = array_create(16, global.inventory);
// Box inventory
for (var i = 0; i < 8; i++) {
	
	if global.dimensionalBox[i] != undefined {
		draw_text(xx + 178, yy + 28 + (i * 16), global.dimensionalBox[i].nameShort);
	} else {
		draw_sprite_ext(DimensionalBoxEmptySprite, -1, xx + 184, yy + 39 + (i * 16), 0.5, 0.5, 0, c_white, 1);
	}
	
}

// Player inventory
for (var i = 0; i < 8; i++) {
	if global.inventory[i] != undefined {
		draw_text(xx + 33, yy + 28 + (i * 16), global.inventory[i].nameShort);
	} else {
		draw_sprite_ext(DimensionalBoxEmptyInventorySprite, -1, xx + 38, yy + 23 + (i * 16), 0.5, 0.5, 0, c_white, 1);
	}
}

// Player heart movement