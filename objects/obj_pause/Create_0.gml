persistent = true;
depth = -10000;

global.paused = false;
global.paused_cas = -1;

if (instance_number(obj_pause) > 1) instance_destroy();