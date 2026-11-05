function noviny_penize(){
    var clk = global.pocet_novin *2;
    global.gold += clk;
    global.pocet_item -= global.pocet_novin;
    global.pocet_novin =0;
    
    show_debug_message(global.pocet_item);
}