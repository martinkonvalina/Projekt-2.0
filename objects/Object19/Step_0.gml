if(global.player_karta>global.dealer_karta)
{
    instance_create_layer(300, 30, "Instances", obj_player);
}
else if (global.player_karta<global.dealer_karta)
{
    instance_create_layer(300, 30, "Instances", obj_gamble_man);
}
else {
	instance_create_layer(300, 30, "Instances", obj_skill_man);
}
