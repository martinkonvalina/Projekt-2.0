draw_self();
if (point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom)) {
    draw_set_font(fn_3);
    draw_set_colour(c_white);
    draw_text(x+80, y+20, "Vylepšovač");
}