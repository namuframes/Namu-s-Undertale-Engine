function portrait_set(name,	portrait_asset) {
	if (!variable_global_exists("portraits")) {
		global.portraits = {};	
	};
	if (asset_get_type(portrait_asset) = asset_object) {
		struct_set(global.portraits, name, portrait_asset);
	};
}