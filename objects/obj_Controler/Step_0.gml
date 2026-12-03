if (global.paused) exit;
if(room == les && global.prosel == true)
{
if (alarm[0] > 0) {
    global.cas  = ceil(alarm[0] / room_speed);
}
    
}
var blizko = false;

if (room == les) {
    with (obj_ohen) {
        if (distance_to_object(obj_player) < 10) {
            blizko = true;
        }
    }
}

if (blizko && keyboard_check_pressed(ord("E"))&&global.pocet_item < 1&& global.cas<=0) 
{
    global.ohen = true;
    if(global.cas < 1)
    {
        global.cas = global.max_cas;
        alarm[0] = room_speed * global.max_cas;
    }
randomise();

with (obj_noviny) {
    instance_destroy();
}

var pocet_novin = 30;
var sirka = sprite_get_width(spr_noviny);
var vyska = sprite_get_height(spr_noviny);

for (var i = 0; i < pocet_novin; i++) {

    var pokusy = 0;
    var umisteno = false;

    while (pokusy < 100 && !umisteno) {

        var xx = irandom_range(sirka div 2, room_width - sirka div 2);
        var yy = irandom_range(vyska div 2, room_height - vyska div 2);

        
        if (!collision_rectangle(
            xx - sirka / 2,
            yy - vyska / 2,
            xx + sirka / 2,
            yy + vyska / 2,
            all,
            false,
            true
        )) {
            instance_create_layer(xx, yy, "Instances", obj_noviny);
            obj_noviny.image_xscale = 0.3;
            obj_noviny.image_yscale = 0.3;
            umisteno = true;
        }

        pokusy++;
    }
}
with (obj_jabko) {
    instance_destroy();
}

var pocet_jablek = 50;
var sirkaj = sprite_get_width(spr_jablko);
var vyskaj = sprite_get_height(spr_jablko);

for (var i = 0; i < pocet_jablek; i++) {

    var pokusyj = 0;
    var umistenoj = false;

    while (pokusyj< 100 && !umistenoj) {

        var xj = irandom_range(sirkaj div 2, room_width - sirkaj div 2);
        var yj = irandom_range(vyskaj div 2, room_height - vyskaj div 2);

        
        if (!collision_rectangle(
            xj - sirkaj / 2,
            yj - vyskaj / 2,
            xj + sirkaj / 2,
            yj + vyskaj / 2,
            all,
            false,
            true
        )) {
            instance_create_layer(xj, yj, "Instances", obj_jabko);
            obj_jabko.image_xscale = 0.3;
            obj_jabko.image_yscale = 0.3;
            umistenoj = true;
        }

        pokusyj++;
    }
}
}