randomise();
var pocet = instance_number(obj_kmen);
show_debug_message(pocet);
if(pocet> 0)
{
    var rand = irandom(pocet -1);
     global.loot_tree= instance_find(obj_kmen, rand);

    with (obj_kmen) {
        has_item = false;
        taked = false;
    }

    with (global.loot_tree) {
        has_item = true;
    }
    show_debug_message("Vybran strom cislo: " + string(rand));
}
