/// @description Insert description here
// You can write your code in this editor
//global.grid = mp_grid_create(0, 0, room_width div 16, room_height div 16, 16, 16);

var blocked_tiles_array = [3, 1, 103, 101, 54, 50, 2, 102, 28, 26, 78, 76];


var cell_size = 16;
var grid_w = room_width div cell_size;
var grid_h = room_height div cell_size;
global.grid = mp_grid_create(0, 0, grid_w, grid_h, cell_size, cell_size);

mp_grid_add_instances(global.grid, obj_wall, false);
mp_grid_add_instances(global.grid, obj_tree_place_holder, false);
mp_grid_add_instances(global.grid, obj_type_1_tree_big, false);
mp_grid_add_instances(global.grid, obj_iron_rock, false);
mp_grid_add_instances(global.grid, obj_house_1, false);
mp_grid_add_instances(global.grid, obj_house_small, false);
//mp_grid_add_instances(global.grid, obj_Tree, false);
//mp_grid_add_instances(global.grid, obj_River, false);
var layer_id = layer_get_id("Tiles_main_waters");
var tilemap_id = layer_tilemap_get_id(layer_id);


for (var i = 0; i < grid_w; i++) {
    for (var j = 0; j < grid_h; j++) {
        var tile_index = tilemap_get_at_pixel(tilemap_id, i * cell_size, j * cell_size);

		for(var k = 0; k < array_length(blocked_tiles_array); k++)
		{
			if (tile_index == blocked_tiles_array[k])
			{
				 mp_grid_add_cell(global.grid, i, j);
			}
		}
    }
}
