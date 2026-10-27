draw_set_font(fn_1);
draw_set_color(c_yellow);
draw_text(20, 10, "Money: " + string(global.gold));
draw_set_color(c_purple);
draw_text(20, 40, "Itemy: " + string(global.pocet_item) + " / " + string(global.itemy_max));

