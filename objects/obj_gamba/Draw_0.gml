draw_set_font(fn_1);

if (!rozdano)
{
draw_text(350, 100, "Tvoje sazka: " + string(sazka) + " zlata");
draw_text(350, 130, "Vsad si A/D");
   
}

if (rozdano) {
    draw_text(420, 240, vysledek);


    
}
else {
     if (global.gold == 0) {
        draw_text(350, 270, "Prohral jsi vsechny svoje penize :(");
    }
    else {
    	draw_text(350, 250, "Klikni E pro vylosovani karty!");
    }
    
}

instance_create_layer(892,417, "Instances", obj_exit_1);
