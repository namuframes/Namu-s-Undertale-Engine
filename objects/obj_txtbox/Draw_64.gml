LIVE;
//if (!is_struct(writer)) {exit}
switch(type) {
	case BOX_TYPE.overworld:
		var text_pos = {x: 14,y: 10};
		draw_box(x,y,width,height);
		
		if (instance_exists(portrait)) {
			var s = 58;
			var off_x = portrait.sprite_xoffset;
			var off_y = portrait.sprite_yoffset;
			var spr_width = portrait.sprite_width;
			var spr_height = portrait.sprite_height;
			var _x = x+width*.13,	_y = y+height*.5;
			portrait.draw((_x+off_x)-spr_width/2,(_y+off_y)-spr_height/2);

			text_pos.x += s;
		}

		var final_length = (width-text_pos.x-4)
		text_draw(x+text_pos.x,y+text_pos.y,final_length)
	break;
	
	case BOX_TYPE.shop:
		depth = obj_shopManager.depth-1
		var _x = obj_shopManager.txt.x
		var _y = obj_shopManager.txt.y
		text_draw(_x,_y,200)
	break;
}
