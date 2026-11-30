if (!global.paused) exit;

var gw = display_get_gui_width();
var gh = display_get_gui_height();

draw_sprite_stretched_ext(spr_pauza_stin, 0, 0, 0, gw, gh, c_white, 0.6);
draw_sprite(spr_pauza, 0, (gw - sprite_get_width(spr_pauza)) / 2, (gh - sprite_get_height(spr_pauza)) / 2);