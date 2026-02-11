/// @description Insert description here
// You can write your code in this editor

	if(state == "cutting_tree")
	{
		obj_inventory.add_item(
		{
			spr: spr_log,
			stackable: true,
			quantity: 10,
			max_quantity: 30
		});
	
		//later on add a fish to the inventory, and add fishing exp
		show_debug_message(target_tree_inst.tree_health)
		target_tree_inst.tree_health--;
		show_debug_message("tree cut!")
		if(target_tree_inst.tree_health != 0)
		{
			alarm[1] = room_speed * 3;
		}
		else
		{ 
			state = "idle"
			show_debug_message("depleted")
		}
	}
