function portrait_get(name) {
	if (portrait_exists(name)) {
		return global.portraits[$ name];	
	}
	return noone;
}