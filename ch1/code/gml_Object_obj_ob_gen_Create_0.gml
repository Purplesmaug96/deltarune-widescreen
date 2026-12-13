timer = 999;
con = 0;
global.charinstance[0] = obj_mainchara;
global.charinstance[1] = global.cinstance[0];
global.charinstance[2] = global.cinstance[1];
battlealpha = 0;
whitecon = 0;
whitetimer = 0;

obj_widescreen_manager.room_start_patch();

xx = raw_camerax();
yy = raw_cameray();
ww = camerawidth();
hh = cameraheight();
