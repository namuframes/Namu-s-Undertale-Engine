var killsef = false;
switch(destroy_method) {
	case DIR.LEFT:
		if (bbox_right < box.bbox_left) {killsef = true};
	break;
	case DIR.RIGHT:
		if (bbox_left > box.bbox_right) {killsef = true};
	break;
	case DIR.UP:
		if (bbox_bottom < box.bbox_top) {killsef = true};
	break;
	case DIR.DOWN:
		if (bbox_top > box.bbox_bottom) {killsef = true};
	break;
		
	default:
		if (is_callable(destroy_method)) {
			script_execute(destroy_method)	
		}
	break;
};
if (killsef) {instance_destroy(); exit};