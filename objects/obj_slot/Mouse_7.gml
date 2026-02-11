/// @description Insert description here
// You can write your code in this editor
if(obj_inventory.selected_1_row != -1)
{
	
	obj_inventory.selected_2_row = slot_row- 1
	obj_inventory.selected_2_colomn = slot_colomn- 1
	obj_inventory.switch_slots();
}

mouse_released = true




layer_set_visible("ItemMenu", true)



obj_btn_drop.ob = id;

obj_item_menu.slot_id = id;


obj_item_menu.item = item;

if(obj_btn_use.item1 != "")
{
	obj_inventory_manager.use( obj_btn_use.item1, item)
	
	obj_btn_use.item1 = ""
	obj_btn_use.item2 = ""
	
	layer_set_visible("ItemMenu", false)
}
