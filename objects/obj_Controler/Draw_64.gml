if(room !=Konec)
{
draw_set_font(fn_1);
draw_set_color(c_yellow);
draw_sprite_ext(peniz, 0, 12, 28, 0.5, 0.5, 0, c_white, 1);
draw_text(100, 10, "Money: " + string(global.gold));
draw_set_color(c_purple);
draw_text(100, 40, "Itemy: " + string(global.pocet_item) + " / " + string(global.itemy_max));
    
}
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_top);


if(room == les)
{
var sirka = 200;
var vyska = 18;

var xx = display_get_gui_width() - sirka - 30;
var yy = 30;

var pomer = global.cas / global.max_cas;
pomer = clamp(pomer, 0, 1);

draw_set_color(c_black);
draw_rectangle(xx, yy, xx + sirka, yy + vyska, false);

if (pomer > 0.5) {
    draw_set_color(c_lime);
}
else if (pomer > 0.25) {
    draw_set_color(c_yellow);
}
else {
    draw_set_color(c_red);
}

draw_rectangle(xx, yy, xx + sirka * pomer, yy + vyska, false);

draw_set_font(fn_4);
draw_set_color(c_black);
draw_set_halign(fa_right);
draw_text(xx + sirka, yy - 22, string(global.cas) + " s");

draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);
}
if(room == les && global.prosel == true)
{
if (alarm[0] > 0) {
    
}
    else
    {
        draw_set_font(fn_3);
        draw_text(640,20,"Dnes už to stači budu pokračovat zítra");
    }
}
if (room == les && global.pocet_item >= 1&& global.cas<=0) 
{
    draw_set_font(fn_3);
    draw_text(640,50,"Musím prodat svoje věci než půjdu na další den");
}

if(room == les && global.itemy_max == global.pocet_item)
{
    draw_set_font(fn_3)
    draw_set_color(c_white);
    draw_text(640, 700, "Máš plný inventář");
}

if (room == les)
{
    var sirka = 200;
    var vyska = 16;

    var xx = display_get_gui_width() - sirka - 30;
    var yy = 90;

    
    var sebrano = global.celkem_sebrano

    var maximum = 80;

    var pomer = 0;

    if (maximum > 0) {
        pomer = sebrano / maximum;
    }

    pomer = clamp(pomer, 0, 1);

    
    draw_set_font(fn_4);
    draw_set_halign(fa_right);
    draw_set_color(c_black);

    draw_text(xx + sirka, yy - 22, "Itemy: " + string(sebrano) + " / " + string(maximum));

    
    draw_set_color(c_black);
    draw_rectangle(xx, yy, xx + sirka, yy + vyska, false);

    
    draw_set_color(c_lime);
    draw_rectangle(xx, yy, xx + sirka * pomer, yy + vyska, false);

    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    draw_set_color(c_black);
    
    if(maximum == sebrano)
    {
        room_goto(Konec);
    }
}


