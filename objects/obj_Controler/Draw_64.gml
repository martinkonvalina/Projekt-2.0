draw_set_font(fn_1);


var bar_x = 20;
var bar_y = 10;
var bar_width = 180;
var bar_height = 15;

draw_set_color(c_black);
draw_rectangle(bar_x, bar_y, bar_x + bar_width, bar_y + bar_height, false);

draw_set_color(c_red);
var hp_width = bar_width * (global.playerhp / global.maxhp);
draw_rectangle(bar_x, bar_y, bar_x + hp_width, bar_y + bar_height, false);


draw_set_color(c_yellow);
draw_text(20, 40, "Money: " + string(global.gold));
