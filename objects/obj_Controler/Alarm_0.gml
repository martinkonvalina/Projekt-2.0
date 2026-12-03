audio_play_sound(prohra, 1, false);
with (obj_noviny) {
    instance_destroy();
    global.cas  = 0;
}
with (obj_jabko) {
    instance_destroy();
    global.cas  = 0;
}
global.gold = global.gold/2;
global.pocet_item = 0;
with (obj_player)
{
    x = xstart;
    y = ystart;
}
global.cas = global.max_cas;
alarm[0] = room_speed * global.cas;