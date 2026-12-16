function has_cutscene_command(target=id,_return_array_length=true){
	if (instance_exists(target) && variable_instance_exists(target,CUTSCENE_VARIABLE)) {
		if (_return_array_length) {
			return array_length(get_cutscene_variable(target));
		} else {return true};
	}
	return false;
}