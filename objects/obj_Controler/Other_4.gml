    randomise();
var pocet = instance_number(obj_kmen);
global.celkem = 0;

with (obj_kmen) {
    has_item = false;
    taked = false;
}

if (pocet >= 2) {
    repeat (4) {
        var rand = irandom(pocet - 1);
        var tree = instance_find(obj_kmen, rand);

        while (tree.has_item) {
            rand = irandom(pocet - 1);
            tree = instance_find(obj_kmen, rand);
        }

        tree.has_item = true;
        global.celkem++;
    }
}


/*if (room == les && global.prosel) {
    alarm[0] = room_speed * global.cas;*/
if(room == les)
{
randomise();

with (obj_noviny) {
    instance_destroy();
}

var pocet_novin = 10;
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

var pocet_jablek = 10;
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

if (room == les) {
    if (global.z_obchodu) {
        global.z_obchodu = false;
    } else {
        global.cas = global.max_cas;
        alarm[0] = room_speed * global.cas;
    }
}