window_set_size(1920,1080)

global.gold = 1000;
global.playerhp = 100;
global.maxhp= 100;
global.plushp=0;
global.move_speed = 2;
global.pocet_item = 0;
global.itemy_max = 5;
global.pocet_novin = 0;
global.pocet_jablek = 0;

global.return_room = noone;
global.return_x = 0;
global.return_y = 0;

global.skilltree_open = false;

global.rychlost = 1;
global.max_cas = 20;
global.cas = 0;
global.cas_up = 1;
global.magnet   = 1;
global.sila = 1;

global.hodnota = 0;

global.dealer_karta = 0;
global.player_karta = 0;

persistent = true;

if (!variable_global_exists("return_room")) {
    global.return_room = noone;
    global.return_x = 0;
    global.return_y = 0;
}

global.loot_tree = noone;


global.prosel = false;

global.ohen = false;
global.music_inst = audio_play_sound(soundtrack, 0, true);
audio_sound_gain(global.music_inst, 0.35, 0);
global.z_obchodu = false;
global.cas_zbyva = -1;

global.nwm = 0;


global.celkem = 0;
global.noviny_max = 0;
global.jablka_max  = 0;
global.celkem_sebrano = 0;