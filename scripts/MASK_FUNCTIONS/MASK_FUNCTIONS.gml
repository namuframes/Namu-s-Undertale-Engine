function draw_set_mask(ref = 1, alphatestref = 127) {
	gpu_set_stencil_enable(true);
	draw_clear_stencil(0);
	gpu_set_stencil_ref(ref);
	gpu_set_stencil_func(cmpfunc_always);
	gpu_set_stencil_pass(stencilop_replace);

	gpu_set_colourwriteenable(false, false, false, false);
	gpu_set_alphatestenable(true);
	gpu_set_alphatestref(alphatestref);
}

function draw_reset_mask() {
	gpu_set_colourwriteenable(true, true, true, true);
	gpu_set_alphatestenable(false);
}

function draw_on_mask() {
	gpu_set_stencil_pass(stencilop_keep);
	gpu_set_stencil_func(cmpfunc_equal);
}

function draw_not_on_mask() {
	gpu_set_stencil_pass(stencilop_keep);
	gpu_set_stencil_func(cmpfunc_notequal);
}

function draw_end_mask() {
	draw_not_on_mask();
	gpu_set_stencil_enable(false);
}