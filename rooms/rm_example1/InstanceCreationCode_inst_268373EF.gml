c_dialogue("");
c_question("Shop (Buggy)",function(){create_shop(parShopKeeper)});
c_question("Encounter",function(){battle_start(0)});
c_question("Fake Encounter",function(){battle_start(0,true,,,,true)});
c_question("Language Example", function() {
	c_dialogue([
		lang_text("Sign.Example1"),
		lang_text("Sign.Example2")
	])	
})