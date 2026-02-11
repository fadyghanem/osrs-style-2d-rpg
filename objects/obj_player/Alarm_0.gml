/// @description Insert description here
// You can write your code in this editor
if(state == "fishing")
{
	//later on add a fish to the inventory, and add fishing exp
	show_debug_message("fish cought!")
	global.skill_levels.fishing++;
	alarm[0] = room_speed * 3;
}
