has_my_layer = function() {
	return struct_exists(obj_depth_manager.layers_instance, layer)
}

my_layer_instances = function() {
	if (has_my_layer()) {
		return obj_depth_manager.layers_instance[$ layer];
	}
	return [];
}

with_each_instance = function(_func) {
	if (has_my_layer()) {
		var a = my_layer_instances()
		for(var i = 0; i < array_length(a); i++) {
			with(a[i]) {script_execute(_func)}
		}
	}
}

draw = function() {
	with_each_instance(function() {
		visible = false;
		event_perform(ev_draw,0)	
	})
};