if (array_length(instances) > 0) {
	for(var i = 0; i < array_length(instances); i++) {
		if (!instance_exists(instances[i])) {array_delete(instances,i,1)}
	}
	
	array_sort(instances,function(c,n) {
		var cb = round(c.bbox_bottom)
		var nb = round(n.bbox_bottom)
		if (cb != nb) {
			return cb-nb	
		} else {
			return cb-1
		}
	})

	var lyi_output = {};
	for(var i = 0; i < array_length(instances); i++) {
		if (!instance_exists(instances[i])) {array_delete(instances,i,1)}
		var layer_exist = false;
		var ilayer = instances[i].layer
		with(obj_depth_draw) {if (layer == ilayer) {layer_exist = true}};
		if (!layer_exist) {
			instance_create_layer(0,0,ilayer,obj_depth_draw)
		};
		if (!struct_exists(lyi_output,ilayer)) {struct_set(lyi_output,ilayer,[])}
		array_push(lyi_output[$ ilayer], instances[i].id);
	};
	layers_instance = lyi_output;
};