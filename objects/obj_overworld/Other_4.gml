if (!instance_exists(obj_cam)) {
	instance_create_depth(0,0,0,obj_cam);
}
global.region.name = string_get_suffix(room_get_name(room),1)
if (!struct_exists(global.region.kills, global.region.name)) {
	region_set_kill(0)
};