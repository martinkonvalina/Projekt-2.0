draw_set_color(c_white);
draw_set_font(fn_1)
if (rozdano) {
    
    draw_text(420, 240, vysledek);
    if(global.gold==0)
    {
        draw_text(350, 270, "Prohral jsi vsechny svoje penize :(");
    }
    instance_create_layer(892, 417, "Instances", obj_exit);
}
else
{
     draw_text(350, 250, "KLikni E pro vylosovani karty!");

}
