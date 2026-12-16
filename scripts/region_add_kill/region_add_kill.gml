function region_add_kill(amount, region = global.region.name){
	if (struct_exists(global.region.kills, region)) {
		struct_set(global.region.kills,region,global.region.kills[$ region]+amount);
	};
}