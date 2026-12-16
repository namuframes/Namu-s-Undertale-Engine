function gaster_cutscene_01(){
	c_dialogue("<face,gaster>* I'm wing dinging, gaster bro.");
	c_wait_dialogue()
	c_move(id,20,0,1.5,true,true);
	c_wait_move(id)
	c_dialogue("<face,gaster>* Yeah yeah,<w><face,side> I'm awesome")
	c_wait_dialogue()
	c_face_at(obj_gaster,DIR.DOWN,0,0);
}