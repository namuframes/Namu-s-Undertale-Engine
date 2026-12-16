/// @description 
if (instance_exists(target)) {
	if (is_actor(target)) {target.talk = false}
}
if (instance_exists(portrait)) {
	instance_destroy(portrait);
};