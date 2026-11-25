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



global.cas = global.max_cas;
alarm[0] = room_speed * global.cas;