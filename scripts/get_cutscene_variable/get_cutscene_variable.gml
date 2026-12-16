function get_cutscene_variable(target=id) {
	if (has_cutscene_command(target,false)) {//If the variable exists, return it
		return variable_instance_get(target,CUTSCENE_VARIABLE);
	} else {return []}; //Else return an empty shit
}