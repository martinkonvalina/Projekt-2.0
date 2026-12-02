global.gold = 100;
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
global.cas = global.max_cas;
global.cas_up = 1;
global.magnet   = 1;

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
audio_play_sound(soundtrack, 0, true);
global.z_obchodu = false;
global.cas_zbyva = -1;