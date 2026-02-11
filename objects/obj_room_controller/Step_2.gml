/// @description Insert description here
// You can write your code in this editor
with(all)
{
	/*
	if(object_index != obj_inventory && object_index != obj_armory && object_index != obj_item)
	{
		*/
		
	if(!on_ui_layer)
	{
		depth = -obj_player.y
	
		if(y < obj_player.y)
		{	
			depth = obj_player.depth + 10;
		}
		else 
		{
			depth = obj_player.depth - 10;
		}
	}
}
