var ps = sprite_index, is_me = false;
with(obj_txtbox) {if (target = other.id) {is_me=true}};
interaction_behaviour();	
if (sprite_index = get_sprite(face,0) || sprite_index = get_sprite(face,1)) {
	if (talk) {
		sprite_index = get_sprite(face,1);
		image_speed = 1;
		was_talking = true
	} else if (was_talking) {
		if (wait_index([0])) {
			sprite_index = get_sprite(face,0);
			image_speed = 0;
			was_talking = false;
		};
	};
}

step();