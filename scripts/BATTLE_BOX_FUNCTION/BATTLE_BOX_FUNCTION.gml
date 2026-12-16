function box_tween(_width=undefined,_height=undefined,_x=undefined,_y=undefined, angle=undefined, ease_type=EASE_LINEAR,spd=3, destroy_method=function(){}){
	var tag = "bulletBorder.";
	with (obj_battle_box) {
		if (is_numeric(_width))		{tween(id,tag+"width","width",_width,ease_type,spd,,destroy_method)};
		if (is_numeric(_height))	{tween(id,tag+"height","height",_height,ease_type,spd,,destroy_method)};
		if (is_numeric(_x))			{tween(id,tag+"x","x",_x,ease_type,spd,,destroy_method)};
		if (is_numeric(_y))			{tween(id,tag+"y","y",_y,ease_type,spd,,destroy_method)};
		if (is_numeric(angle))		{tween(id,tag+"angle","angle",angle,ease_type,spd,,destroy_method)};
	}
}

function box_reset(ease_type=undefined,spd=undefined) {
	var nrm = obj_battle_box.normal;
	box_tween(nrm.width,nrm.height,nrm.x,nrm.y,nrm.angle, ease_type,spd);
}

function box_tweening() {
	with(obj_tweenHandler) {
		if (instance_exists(object)) {
			if (object.object_index == obj_battle_box) {return true}
		};
	};
	return false;
}

function box_is_normal() {
	if (instance_exists(obj_battle_box)) {
		with(obj_battle_box) {
			return round(x) = round(normal.x) && 
			round(y) = round(normal.y) && 
			round(width) = round(normal.width) && 
			round(height) = round(normal.height) &&
			round(angle) = round(normal.angle)
		}
	} else {
		return false
	}
}