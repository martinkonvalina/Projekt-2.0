draw_set_color(c_white);
draw_set_font(fn_1)
if (rozdano) {
    
    draw_text(420, 250, vysledek);
    instance_create_layer(892, 417, "Instances", obj_exit);
}
else
{
     draw_text(350, 250, "KLikni E pro vylosovani karty!");

}