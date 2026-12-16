function bullet_create(_bullet, _x, _y, _speed, _direction, _depth=undefined,	_var_struct=undefined) {
	if (!is_numeric(_depth)) {
		if (instance_exists(obj_battle_box)) {
			_depth = obj_battle_box.depth-100
		} else {
			_depth = depth;	
		}
	};
	var i = instance_create_depth(_x,_y,_depth,_bullet,_var_struct)
	i.speed = _speed;
	i.direction = _direction;
	return i;
};