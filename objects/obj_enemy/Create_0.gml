/// @description Insert description here
// You can write your code in this editor
spawn_x = x
spawn_y = y

alarm[0] = 30

function attack()
{
	
}
function die()
{
	
}

function roam()
{
	
}




function player_move(player_speed, targetX, targetY)
{
	
	if(targetX mod 16 > 8)
		{
			targetX = targetX - (targetX mod 16 - 8)
		}
		else if(targetX mod 16 < 8)
		{
			targetX = targetX + (8 - targetX mod 16)
		}
	
		if(targetY mod 16 > 8)
		{
			targetY = targetY - (targetY mod 16 - 8)
		}
		else if(targetY mod 16 < 8)
		{
			targetY = targetY + (8 - targetY mod 16)
		}
	
	
	var path = path_add();
    if (mp_grid_path(global.grid, path, x, y, targetX, targetY, true)) 
	{
		path_set_kind(path, 1);
        path_start(path, player_speed, path_action_stop, true);
    } 
	else 
	{
        //show_debug_message("No path found!");
		var offsets = [
		
			//one tile offset
			[
				[ 16,  0],	//right
			    [-16,  0],	//left
			    [ 0,  16],	//down
			    [ 0, -16],	//up
			],
			//two tile offset
			[
			    [ 16,  16],	//right down
			    [-16,  16],	//left down
			    [ 16, -16],	//right up
			    [-16, -16],	//left up
			    [ 32,  0],	//right			
			    [-32,  0],	//left			
			    [ 0,  32],	//down			
			    [ 0, -32]	//up			
			],
			//three tile offset 
			[// THIS SHOULD BE FOURTH!
			    [ 32,  32],	//right down	
			    [-32,  32],	//left down		
			    [ 32, -32],	//right up		
			    [-32, -32]	//left up		
			]	
		];

		var best_x = -1;
		var best_y = -1;
		var best_dist = 100000;
		
		var found = false;
		
		for (var j = 0; j < array_length(offsets); j++) 
		{
			
			for (var i = 0; i < array_length(offsets[j]); i++) 
			{
			    var ox = offsets[j][i][0];
			    var oy = offsets[j][i][1];
			    var tx = targetX + ox;
			    var ty = targetY + oy;

			    if (mp_grid_path(global.grid, path, x, y, tx, ty, true)) 
				{
			        var d = point_distance(x, y, tx, ty);
			        if (d < best_dist) 
					{
			            best_dist = d;
			            best_x = tx;
			            best_y = ty;
			        }
					found = true;
			    }
			}
			if(found) break;
		}
		// If we found a nearby reachable tile, go there
		if (best_x != -1) 
		{
		    mp_grid_path(global.grid, path, x, y, best_x, best_y, true);
		    path_set_kind(path, 1);
		    path_start(path, 1, path_action_stop, false);
		} 
		else 
		{
		    show_debug_message("No nearby reachable path found.");
		}
    }
}