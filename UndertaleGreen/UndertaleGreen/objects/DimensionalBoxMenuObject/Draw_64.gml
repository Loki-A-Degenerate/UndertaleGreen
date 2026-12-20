draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(UndertaleFontMenuMono);
var xx = 8;
var yy = 8;
draw_sprite(DimensionalBoxMenuSprite, -1, xx, yy);
draw_sprite_ext(DimensionalBoxDividerSprite, -1, xx + 148, yy + 39, 0.5, 0.5, 0, c_white, 1);

var tempInventory = [];
//array_copy(tempInventory, 0, global.inventory, 0, 8);
var tempBoxInventory = [];
//array_create(8, global.dimensionalBox);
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
	if global.inventory[i + boxOffset] != undefined {
		tempInventory[i] = global.inventory[i + boxOffset];
		draw_text(xx + 33, yy + 28 + (i * 16), tempInventory[i].nameShort);
	} else {
		draw_sprite_ext(DimensionalBoxEmptyInventorySprite, -1, xx + 33, yy + 23 + ((i + 1) * 16), 0.5, 0.5, 0, c_white, 1);
	}
}

// Player heart movement
draw_sprite(SoulMenuSprite, 0, heartX + selectedX, heartY + (selectedY * 16));

// Arrows
if global.inventory[8] != undefined && boxOffset == 0 {
	draw_sprite_ext(InventoryArrowSprite, 0, 24, 24, 1, 1, 0, c_white, 1);
} else if boxOffset > 0 {
	draw_sprite_ext(InventoryArrowSprite, 0, 33, 177, 1, 1, 180, c_white, 1);
}