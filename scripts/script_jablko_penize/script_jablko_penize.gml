function jablko_penize(){
    var clk = global.pocet_jablek*2;
    global.gold += clk;
    global.pocet_item -= global.pocet_jablek;
    global.pocet_jablek=0;
    
    show_debug_message(global.pocet_item);
}