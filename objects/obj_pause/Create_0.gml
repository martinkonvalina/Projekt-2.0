persistent = true;
depth = -10000;

global.paused = false;
global.paused_cas = -1;

nastaveni_otevreno = false;
tahnu_hlasitost = false;
if (!variable_global_exists("hlasitost")) global.hlasitost = 1;

if (instance_number(obj_pause) > 1) instance_destroy();
