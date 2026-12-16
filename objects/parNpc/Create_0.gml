event_inherited();

interaction_behaviour = function() {
	var _x1 = bbox_left-interaction_left, _y1 = bbox_top-interaction_top, _x2 = bbox_right+interaction_right, _y2 = bbox_bottom+interaction_bottom
	if (collision_rectangle(_x1,_y1,_x2,_y2,obj_player_interactor,false,true) && !player_cantmove()) {
		interaction();
	}
}

step = function() {

}
	
draw = function() {
	event_inherited();
}

interaction = function() {
	if (!instance_exists(my_scene)) {	
		if (array_length(scenes) > 0) {
			my_scene = create_cutscene(scenes[page])
			page+= (page < array_length(scenes)-1)
		} else {my_scene = create_cutscene(get_cutscene_variable())};
		reset_sprite = true;
	}
}

scenes = [];
page = 0;

my_scene = noone

image_speed=0;

sprite_down = find_sprite(sprite_down)
sprite_left = find_sprite(sprite_left);
sprite_up = find_sprite(sprite_up);
sprite_right = find_sprite(sprite_right);

set_sprite(DIR.DOWN,[sprite_down,find_sprite(talk_down,sprite_down)])
set_sprite(DIR.UP,[sprite_up,find_sprite(talk_up,sprite_up)])
set_sprite(DIR.LEFT,[sprite_left,find_sprite(talk_left,sprite_left)])
set_sprite(DIR.RIGHT,[sprite_right,find_sprite(talk_right,sprite_right)])

was_talking = false;