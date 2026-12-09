if (instance_exists(obj_pause)) exit;

var pauza = instance_create_depth(0, 0, -10000, obj_pause);
pauza.nastaveni_otevreno = true;
