function set_cutscene_variable(val,target=id){
	if (instance_exists(target)) {
		variable_instance_set(target,CUTSCENE_VARIABLE,val);
	};
}