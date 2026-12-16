function doodle_typer() constructor{
	static prepare = function() {
		index = 0;
		wait= {
			time: 1,
			input: false
		};
		prev_index = index;
		if (instance_exists(manager)) {manager.wipe_surfaces()};
	}
	manager = noone;
	creator = other;
	
	done = false;
	
	skipable = true;
	can_proceed = true;
	is_writing = false;
	voice = noone;
	input = [];
	autopause = false;

	prepare();
	speed = 1;
	
	voice_timer = undefined;

	static sound = function(_soundasset) {voice = _soundasset};
	
	static length = function() {return array_length(input)};
	
	static get_input = function(_val=pos()) {
		if (length() > 0) {
			return input[clamp(_val,0,length()-1)];
		} else {return {char: ""}};
	};
	static get_command = function() {
		if (has_command()) {return get_input().cmd};
	};
	
	static reset = function() {prepare()};
	
	static has_command = function() {return struct_exists(get_input(),"cmd")};

	static char = function(offset=0) {return get_input(pos()-1+offset).char};
	
	static add_index = function(amount) {
		index += amount;
		if (pos() > length()) {index = length()};
	}
		
	static set_wait = function(amount) {wait.time += amount*D_WAIT_DEFAULT_TIME};
	
	static pos = function() {return floor(clamp(index,0,length()))};
	static position = function() {return pos()};
	
	static get_speed = function() {return speed*D_DELTA}
	static skip = function() {
		if (skipable) {
			while(pos() < length()-1) { //Executing certain commands
				if (wait.input) {break};
				if (has_command()) {
					doodle_execute_typer_command(get_command());
				}
				add_index(1);
			}
			wait.time=0;
		}
	}
	
	static step = function() {
		var voice_p = voice;
		if (!instance_exists(creator)) {creator = manager.creator};
		if (pos() < length() && length() > 0) {
			done = false;
			
			if (wait.time <= 0 && !wait.input) {
				if (has_command()) {
					while (has_command() && index < length() && wait.time <= 0 && !wait.input) {
						doodle_execute_typer_command(get_command());
						add_index(1);
					}
				} else {
					add_index(get_speed());
					if (autopause) {
						if (string_count(char(),D_AUTOPAUSE_CHAR) >= 1 && char() != "") {set_wait(.5)};
					};
				}
			} else {
				wait.time -= (wait.time>0)*get_speed();
				if (input_pressed(INPUT_CONFIRM)) {wait.input = false};
			};
			if (instance_exists(manager)) {manager.show = pos()};
		} else {
			done = true;
			if (time_source_exists(voice_timer)) {time_source_destroy(voice_timer)};
		};
		
		var is_valid = string_pos(char(),D_NO_BLIP_STRING) <= 0
		if (prev_index != pos()) {
			is_writing = true;
			prev_index = pos();
		} else {is_writing=false};
		
		if (is_writing) {
			//If the voice changed or I don't have a voice timer
			if (voice_p != voice || !time_source_exists(voice_timer)) {
				//If I already have a voice timer, destroy it
				if (time_source_exists(voice_timer)) {time_source_destroy(voice_timer)};
				
				var _delay = doodle_get_bliprule(voice).delay;
				voice_timer = time_source_create(time_source_game,_delay,time_source_units_seconds,function() {
					doodle_play_blip(voice);
					time_source_reset(voice_timer);
				});
			};
			
			if (is_valid) { //Playing the voice
				time_source_start(voice_timer);
			};
		};
	};
};