function depth_ysort(_instance=id) {
	with(_instance) {
		if (!variable_instance_exists(id, "sort_base_layer")) {
			sort_base_layer = layer;
			sort_base_depth = (layer == -1) ? depth : layer_get_depth(layer);
		};
		if (sort_base_layer != -1) {visible = layer_get_visible(sort_base_layer)};
		depth = sort_base_depth - clamp(bbox_bottom/room_height, 0, 1) * 99;
	};
};