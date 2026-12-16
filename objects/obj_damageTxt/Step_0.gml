switch(string_lower(state)) {
	case "intro":
		if (y-(ystart) <= 0) {state = "outro"; vsp = (vsp/2)*DELTA()}
	break;
	
	case "outro":
		vsp += (1/spd)*DELTA();
		if (y-ystart >= 1) {
			y = ystart;
			vsp=0;
			state = "end";
		}
	break;
	
	case "end":
		
	break;
}

y += vsp;