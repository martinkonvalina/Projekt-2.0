if (!global.paused && !nastaveni_otevreno) exit;

var gw = display_get_gui_width();
var gh = display_get_gui_height();

draw_sprite_stretched_ext(spr_pauza_stin, 0, 0, 0, gw, gh, c_white, 0.6);
var px = (gw - sprite_get_width(spr_pauza)) / 2;
var py = (gh - sprite_get_height(spr_pauza)) / 2;

if (!nastaveni_otevreno)
{
    draw_sprite(spr_pauza, 0, px, py);
    exit;
}

draw_sprite(spr_nastaveni, 0, px, py);

var xx = px + 390;
var yy = py + 166;
var barva = draw_get_color();
draw_set_color(c_black);
draw_rectangle(xx, yy, xx + 200, yy + 18, false);
if (global.hlasitost > 0)
{
    draw_set_color(c_lime);
    draw_rectangle(xx, yy, xx + 200 * global.hlasitost, yy + 18, false);
}

var font = draw_get_font();
var zarovnani = draw_get_halign();
var vyska_textu = draw_get_valign();
draw_set_font(fn_4);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_color(c_white);
draw_text(xx + 205, yy + 9, string(round(global.hlasitost * 100)) + "%");
draw_set_font(font);
draw_set_halign(zarovnani);
draw_set_valign(vyska_textu);
draw_set_color(barva);

if (window_get_fullscreen()) draw_sprite(spr_fajfka, 0, px + 399, py + 234);
