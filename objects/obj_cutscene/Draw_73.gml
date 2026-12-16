if (global.debug) {
	draw_lang_font(fnt_main)
	var _x = 5,	_y = 5;
	if (instance_exists(creator)) {_x = creator.x;	_y = (creator.y-creator.sprite_yoffset)-20;	draw_set_halign(fa_middle)}
	draw_set_colour(c_red); 
	draw_text(_x,_y,index)
	draw_set_colour(c_white); draw_set_halign(fa_left)
	draw_set_font(-1)
}
