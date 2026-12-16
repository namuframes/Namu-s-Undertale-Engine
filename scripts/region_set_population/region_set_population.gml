function region_set_population(str,amount){
	str = string_get_suffix(str);
	struct_set(global.region.population,str,amount);
}