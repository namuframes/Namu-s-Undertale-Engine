with(obj_player) {
	if (place_meeting(x,y,other)) {
		with(other) {
			if (!collided_with_player) {event_user(0)}
			collided_with_player = true
		};
	} else {other.collided_with_player = false};
}