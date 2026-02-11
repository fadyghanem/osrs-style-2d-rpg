/// @description Insert description here
// You can write your code in this editor


/*
// Get camera size
var view_w = camera_get_view_width(cam);
var view_h = camera_get_view_height(cam);

// Get camera's current position
var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);

// Desired camera center (target)
var target_x = target.x - view_w / 2;
var target_y = target.y - view_h / 2;

// Smoothly move camera toward player
cam_x = lerp(cam_x, target_x, follow_speed);
cam_y = lerp(cam_y, target_y, follow_speed);

// Apply new position
camera_set_view_pos(cam, round(cam_x), round(cam_y));

cam_x = clamp(cam_x, 0, room_width - view_w);
cam_y = clamp(cam_y, 0, room_height - view_h);
camera_set_view_pos(cam, round(cam_x), round(cam_y));
*/


if(follow != noone)
{
	xTo = follow.x
	yTo = follow.y
}

x += (xTo - x) /25;
y += (yTo - y) /25;

camera_set_view_pos(cam, x-(camWidth * 0.5), y - (camHeight * 0.5));