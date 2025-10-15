//If player doesn't 
if !instance_exists(ObjCharacter) exit;

//Camera size

var _camWidth = camera_get_view_width(view_camera[0]);

var _camHeight = camera_get_view_height(view_camera[0]);

//Camera coordinates

var _camX = ObjCharacter.x - _camWidth/2;

var _camY = ObjCharacter.y - _camHeight/2;




camera_set_view_pos(view_camera[0], _camX, _camY);

/*if (follow != noone)
{
	xTo = follow.x;
	yTo = follow.y;
}

xTo += (xTo - x)/25;
yTo += (yTo - y)/25;
*/
	