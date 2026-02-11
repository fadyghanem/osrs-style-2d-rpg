/// @description Insert description here
// You can write your code in this editor

show_debug_message(instance_id);
show_debug_message(slot_row)
show_debug_message(slot_colomn)

empty_slot = {
	name: "",
	spr: "",
	stackable: false,
	quantity: 1,
	max_quantity: 1
}
	

image_speed = 0;
selected = false;
mouse_released = true

update_switch = false;

update = function()
{
	//show_debug_message("slots started updating")
	var pointer = 0;
	for(var i = 0; i < obj_inventory.rows; i++)
	{
		for(var j = 0; j < obj_inventory.colomns; j++)
		{
			if(slot_row-1 == i && slot_colomn-1 == j)
			{
				if(obj_inventory.slots[i][j] != -1)
				{
					
					//sprite_index = obj_inventory.slots[i][j]
					//image_alpha = 0.5
					test = obj_inventory.slots[i][j].spr
					test2 = obj_inventory.slots[i][j].quantity
					
					item = obj_inventory.slots[i][j]
					//show_debug_message(obj_inventory.slots[i][j])
					//show_debug_message(sprite_index)
					//var item = instance_create_layer(tempx + 4, tempy + 4, "UI Folder", obj_item)
					//var layer_name = "r" + i + "_slot_" + j;
					//layer_add_instance(layer_name, item)
					//item.sprite_index = obj_inventory.slots[i][j]
			
					
					//show_debug_message("item created")
					////draw_sprite_stretched(slots[i][j], 0, tempx + 4, tempy + 4, 24, 24)
				}
				else
				{
					image_alpha = 1
					test = ""
					
					item = empty_slot
				}
			}
			pointer++;
		}
	}
	//show_debug_message("slots are updated")
}

update();

function drop()
{
	show_debug_message("dropped");
}