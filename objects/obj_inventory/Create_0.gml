/// @description Insert description here
// You can write your code in this editor
margin = 36;
colomns = 4;
rows = 5;
selected_1_row = -1;
selected_1_colomn = -1;
selected_2_row = -1;
selected_2_colomn = -1;

var item2 = {
	name: "Iron Sword",
	spr: spr_sword,
	stackable: true,
	quantity: 1,
	max_quantity: 3
	}

tempx = x
tempy = y

slots = [	
			[-1 ,-1, -1, -1],
			[-1 ,item2, -1, -1],
			[-1 ,-1, -1, -1],
			[-1 ,-1, -1, -1],
			[-1 ,-1, -1, -1]
		];

show_debug_message(slots[1][1]);


function switch_slots()
{
	show_debug_message(slots)
	
	var temp = slots[selected_1_row][selected_1_colomn];
	show_debug_message("this is temp: " + string(temp))
	show_debug_message("this is selected row 1: " + string(selected_1_row))
	show_debug_message("this is selected colomn 1: " + string(selected_1_colomn))
	show_debug_message("this is selected row 2: " + string(selected_2_row))
	show_debug_message("this is selected colomn 2: " + string(selected_2_colomn))
	slots[selected_1_row][selected_1_colomn] = slots[selected_2_row][selected_2_colomn];
	
	slots[selected_2_row][selected_2_colomn] = temp;
	selected_1_row = -1;
	selected_1_colomn = -1;
	selected_2_row = -1;
	selected_2_colomn = -1;
	show_debug_message(slots)
}
//sprite_collision_mask(obj_inventory, true, 2, )

function add_item(item)
{
	show_debug_message(item)
	
	for(var i = 0; i < rows; i++)
	{
		for(var j = 0; j < colomns; j++)
		{
			if(slots[i][j] != -1)
			{
				if(slots[i][j].spr == item.spr)
				{
					show_debug_message("same item found")
				
					if(item.stackable)
					{
						show_debug_message("item stackable")
						if(slots[i][j].quantity + item.quantity <= slots[i][j].max_quantity)
						{
							show_debug_message("quantity doesnt overflow")
							slots[i][j].quantity = slots[i][j].quantity + item.quantity;
							return
						}
						else
						{
							show_debug_message("quantity overflow")
							item.quantity -= (slots[i][j].max_quantity - slots[i][j].quantity);
							slots[i][j].quantity = slots[i][j].max_quantity
							show_debug_message("remainder of quantity: " + string(item.quantity))
							if(item.quantity == 0)
							{
								return
							}
						}
					}
				}	
			}
		}
	}
	for(var i = 0; i < rows; i++)
	{
		for(var j = 0; j < colomns; j++)
		{
			if(slots[i][j] == -1)
			{
				//slots[i][j] = item.spr;
				slots[i][j] = item;
				
				show_debug_message("hi")
				return;		
			}
		}
	}
	show_debug_message("no empty slots found!");
}
/*
for(var i = 0; i < rows; i++)
{
	tempy = y + 4 + ((margin) * i)

	for(var j = 0; j < colomns; j++)
	{
		tempx = x + 4 + ((margin) * j)
		draw_sprite(spr_item_slot, 0, tempx, tempy)
		//var item = instance_create_layer(tempx + 4, tempy + 4, "instances", obj_item)
		
		if(slots[i][j] != -1)
		{
			
			//show_debug_message(slots[i][j])
			//draw_sprite(slots[i][j], 0, tempx, tempy)
			
			
			var item = instance_create_layer(tempx + 4, tempy + 4, "instances", obj_item)
			item.sprite_index = slots[i][j]
			
			item.x_margin = (margin) * j;
			item.y_margin = (margin) * i;
			show_debug_message(depth)
			item.depth = depth - 1000
			item.item_spr = slots[i][j];
			item.item_quantity = 3;
			item.item_desc = "blah blah blah"
			
			show_debug_message("item created")
			//draw_sprite_stretched(slots[i][j], 0, tempx + 4, tempy + 4, 24, 24)
		}
		//show_debug_message(i)
		//show_debug_message(j)
	}	
}

*/