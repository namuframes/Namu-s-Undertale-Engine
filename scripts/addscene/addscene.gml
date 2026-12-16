function addscene(s) {
	if (!variable_instance_exists(id,"scenes")) {scenes = []};
	array_push(scenes, s);
}