// Os recursos de script mudaram para a v2.3.0; veja
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para obter mais informações
function player_cantmove(){
	var _cutscene = false;
	var _fade = false;
	if (instance_exists(obj_cutscene)) {with (obj_cutscene) {if (player_nocontrol = true) {_cutscene = true}}}
	if (instance_exists(obj_fade)) {with (obj_fade) {if (freeze_player = true) {_fade = true}}}
	
	return (instance_exists(obj_menu) || 
	instance_exists(obj_txtbox) || 
	_cutscene || 
	_fade || 
	instance_exists(obj_room_chooser) || 
	instance_exists(obj_shopManager)) ||
	instance_exists(obj_pre_battle) ||
	instance_exists(obj_save_handler)
}