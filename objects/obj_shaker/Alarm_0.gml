if (instance_exists(target)) {
	var t =  (max(1,time)*1.5);
	var loss = ((range*.25)/t)*DELTA();
	if (range_x <= 0 && range_y <= 0) {instance_destroy();	exit};
	if (target.object_index != obj_cam) {
		with(target) {
			var o = other;
			if (variable_instance_exists(id,"shake_x")) {shake_x = o.range_x*o.val};
			if (variable_instance_exists(id,"shake_y")) {shake_y = o.range_y*o.val};
		};
		if (subtract <= 0) {
			range_x -= loss;	range_y -= loss;
			subtract=2;
		} else {
			subtract--;	
		}
		range_x = clamp(range_x,0,infinity);	range_y = clamp(range_y,0,infinity);
		val = -val;
	} else { //Special shake code for CAMERA
		obj_cam.shake_x = random_range(-range_x,range_x)	
		obj_cam.shake_y = random_range(-range_y,range_y)
		range_x -= loss;
		range_y -= loss;
	}
	alarm[0] = t;
} else {
	instance_destroy(id,false)
};