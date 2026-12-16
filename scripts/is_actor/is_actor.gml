function is_actor(_target){
	return variable_instance_exists(_target,"__is_actor") ? _target.__is_actor : false;
}