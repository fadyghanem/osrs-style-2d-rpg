/// @description Insert description here
// You can write your code in this editor
if(tree_health == 0)
{
	tree_health--;
	depleted = true;
	alarm[0] = 240;
}
else if(tree_health > 0)
{
	depleted = false;
}
if(tree_health == -1)
{
	sprite_index = spr_type_1_tree_big_depleted
	show_debug_message("???")
}
