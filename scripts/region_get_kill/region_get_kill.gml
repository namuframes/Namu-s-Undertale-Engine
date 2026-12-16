function region_get_kill(region=global.region.name){
	if (struct_exists(global.region.kills,region)) {
		return global.region.kills[$ region];
	}
	return false
}