function mask_on_box(_bool) {
	if (_bool && instance_exists(obj_battle_box)) {
		draw_set_mask(1);
		with (obj_battle_box) {
			mask_draw();
		}
		draw_reset_mask();
		draw_on_mask();
	} else {
		draw_end_mask();
	}
}