/// @description Insert description here
// You can write your code in this editor
if(	(!obj_inventory.visible || instance_position(mouse_x, mouse_y, obj_inventory) == noone) &&
	(!obj_armory.visible || instance_position(mouse_x, mouse_y, obj_slot) == noone) &&
	( !global.UI_click )
	)
{
	//show_debug_message( instance_position(mouse_x, mouse_y, obj_slot))
	
	if (mouse_check_button_pressed(mb_left)) 
	{
	    var targetX = mouse_x;
	    var targetY = mouse_y;
	
		if(mouse_x mod 16 > 8)
		{
			targetX = targetX - (mouse_x mod 16 - 8)
		}
		else if(mouse_x mod 16 < 8)
		{
			targetX = targetX + (8 - mouse_x mod 16)
		}
	
		if(mouse_y mod 16 > 8)
		{
			targetY = targetY - (mouse_y mod 16 - 8)
		}
		else if(mouse_y mod 16 < 8)
		{
			targetY = targetY + (8 - mouse_y mod 16)
		}
	

		target_fish_inst = instance_position(mouse_x, mouse_y, obj_fish)
		target_tree_inst = instance_position(mouse_x, mouse_y, obj_type_1_tree_big)
		target_rock_inst = instance_position(mouse_x, mouse_y, obj_iron_rock)
	
		 if (target_fish_inst != noone) 
		 {
	        // Clicked on pond
	        state = "going_fish";
	    } 
		else if (target_tree_inst != noone) 
		{
	        // Clicked on pond
	        state = "going_to_cut_tree";
			if(x > target_tree_inst.x)
			{
				targetX = target_tree_inst.x + 8
			}
			else
			{
				targetX = target_tree_inst.x - 8
			}
			show_debug_message(state)
	    } 
		else if (target_rock_inst != noone) 
		{
	        // Clicked on pond
	        state = "going_to_mine_ore";
			if(x > target_rock_inst.x)
			{
				targetX = target_rock_inst.x + 8
			}
			else
			{
				targetX = target_rock_inst.x - 8
			}
			show_debug_message(state)
	    } 
		else
		{
	        // Clicked regular ground
			state = "idle";
	        state = "moving";
	    }
		player_move(1, targetX, targetY)
		show_debug_message(state)
	}
}
global.UI_click = false;

//show_debug_message(state);
//player_direction(direction);

if (path_index != -1) {
	
	
	
	if(direction == 90)
	{
		sprite_index = spr_nama_walk_up;
		player_dir = "up";
	}
	else if (direction == 270)
	{
		sprite_index = spr_nama_walk_down;
		player_dir = "down";
	}
	else if(direction < 270 && direction > 90)
	{
		sprite_index = spr_nama_walk_left;
		player_dir = "left";
	}
	else
	{
		sprite_index = spr_nama_walk_right;
		player_dir = "right";
	}
	
	
} else {
    //image_speed = 0; // stop animation
    //image_index = 0; // reset to idle frame
	if (
	state != "going_fish" 
	&& state != "fishing" 
	&& state != "going_to_cut_tree" 
	&& state != "cutting_tree"
	&& state != "going_to_mine_ore"
	&& state != "mining_ore"
	
	)
	{
		state = "idle"
	}
	//show_debug_message(state)
	var last_sprite = sprite_index;
	if(state == "idle") 
	{
	    switch (player_dir) {
	        case "up":    sprite_index = spr_nama_idle_up_1; break;
	        case "down":  sprite_index = spr_nama_idle_down; break;
	        case "left":  sprite_index = spr_nama_idle_left; break;
	        case "right": sprite_index = spr_nama_idle_right; break;
	    }
	}
	else if(state == "going_fish") 
	{
    // Done walking to fishing spot
	    if (point_distance(x, y, target_fish_inst.x, target_fish_inst.y) < 64) 
		{
	        state = "fishing";
			if(alarm[0] == -1)
			{
				alarm[0] = room_speed * 3; // start fishing for 3 seconds
			}
			
			if(x + 32 <= target_fish_inst.x + 10 && x + 32 >= target_fish_inst.x - 10)
			{
				sprite_index = spr_nama_fish_right
			}
			else if(x - 32 <= target_fish_inst.x + 10 && x - 32 >= target_fish_inst.x - 10)
			{
				sprite_index = spr_nama_fish_left
			}
			else if(y + 32 <= target_fish_inst.y + 10 && y + 32 >= target_fish_inst.y - 10)
			{
				sprite_index = spr_nama_fish_down
			}
			else if(y - 32 <= target_fish_inst.y + 10 && y - 32 >= target_fish_inst.y - 10)
			{
				show_debug_message("here up");
				sprite_index = spr_nama_fish_up
			}
			//image_index = 0;
	        //sprite_index = spr_nama_fish_down;
	        show_debug_message("Started fishing!");
	    }
	}
	else if(state == "going_to_cut_tree") 
	{
		 state = "cutting_tree";
		 
		 show_debug_message(target_tree_inst.depleted)
if(!target_tree_inst.depleted)
{
		 if(alarm[1] == -1)
		 {
			alarm[1] = room_speed * 3; // start fishing for 3 seconds
		 }
		 show_debug_message(state)
		if(y > target_tree_inst.y + 5)
		{
			sprite_index = spr_cut_wood_up_Sheet
		}
		else if(y < target_tree_inst.y - 10)
		{
			sprite_index = spr_cut_wood_Down_Sheet
		}
		else if(x > target_tree_inst.x)
		{
			sprite_index = spr_cut_wood_left_Sheet
		}
		else if(x < target_tree_inst.x)
		{
			sprite_index = spr_cut_wood_right_Sheet
		}
		show_debug_message("Started cutting tree!");
		}
else
{
	state = "idle"
	show_debug_message("this tree is depleted!")
}

	}
	else if(state == "going_to_mine_ore") 
	{
		 state = "mining_ore";
		 if(alarm[2] == -1)
		 {
			  alarm[2] = room_speed * 3; // start fishing for 3 seconds
		 }
		
		 //show_debug_message(state)
		 //show_debug_message(target_rock_inst.y)
		 //show_debug_message(y)
		if(y > target_rock_inst.y + 5)
		{
			sprite_index = spr_nama_mine_up
		}
		else if(y < target_rock_inst.y - 10)
		{
			sprite_index = spr_nama_mine_down
		}
		else if(x > target_rock_inst.x)
		{
			sprite_index = spr_nama_mine_left
		}
		else if(x < target_rock_inst.x)
		{
			sprite_index = spr_nama_mine_right
		}
		show_debug_message("Started mining ore!");
	}
}


