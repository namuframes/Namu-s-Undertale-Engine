draw = function() {
	draw_self();
}

addscene(function() {
	destroy_self = false;
	c_dialogue([
		"* You just stepped on a#<yellow>Cutscene Trigger!",
		"<face,gaster><talker,obj_gaster>* YEAH!<w>#And I'm Gaster!<talker>",
		"<face>* And he's...<w> Gaster"
	]);
});

addscene(function() {
	c_dialogue([
		"* You stepped on the#<yellow>Cutscene Trigger</c><w>#again!",
		"* This is just a second variation."
	]);
	destroy_self = true;
});