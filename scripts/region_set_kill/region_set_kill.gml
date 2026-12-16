function region_set_kill(amount, region=global.region.name){
	struct_set(global.region.kills,region,amount);
};