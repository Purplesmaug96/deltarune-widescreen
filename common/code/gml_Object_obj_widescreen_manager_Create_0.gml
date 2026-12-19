ossafe_ini_open("widescreen.ini");

if (ini_read_real("GRAPHICS", "widescreen_width", 0) == 0) {
    global.widescreen_width = round(display_get_width() / (display_get_height() / 480));
}
else {
    global.widescreen_width = ini_read_real("GRAPHICS", "widescreen_width", 0);
}

global.widescreen_half_width = global.widescreen_width / 2;

global.widescreen_aspect = global.widescreen_width / 480;
global.default_aspect = 4 / 3;

if (!ini_key_exists("GRAPHICS", "widescreen_width")) {
    ini_write_real("GRAPHICS", "widescreen_width", 0);
}

global.native_res = ini_read_real("GRAPHICS", "native_res", 0);
if (!ini_key_exists("GRAPHICS", "native_res")) {
    ini_write_real("GRAPHICS", "native_res", 0);
}
if (global.native_res) {
    window_set_size(global.widescreen_width * (display_get_height() / 480), display_get_height());
    global.native_res_mult = display_get_height() / 480;
    surface_resize(application_surface, global.widescreen_width * (display_get_height() / 480), display_get_height());
}
else {
    window_set_size(global.widescreen_width, 480);
    global.native_res_mult = 1;
    surface_resize(application_surface, global.widescreen_width, 480);
}

global.native_res_div = 1 / global.native_res_mult;

global.widescreen_mult = global.widescreen_width / 640;
global.widescreen_div = 1 / global.widescreen_mult;
global.widescreen_diff = global.widescreen_width - 640;
global.widescreen_half_diff = global.widescreen_diff / 2;
global.widescreen_quarter_diff = global.widescreen_diff / 4;

global.target_fps = ini_read_real("GRAPHICS", "fps", 30);
if (!ini_key_exists("GRAPHICS", "fps")) {
    ini_write_real("GRAPHICS", "fps", global.target_fps);
}

global.spdmult = 30 / global.target_fps;
global.spddiv = 1 / global.spdmult;

global.hide_battleui_textbox = ini_read_real("GRAPHICS", "hide_battleui_textbox", 0);
if (!ini_key_exists("GRAPHICS", "hide_battleui_textbox")) {
    ini_write_real("GRAPHICS", "hide_battleui_textbox", global.hide_battleui_textbox);
}

global.move_dd_ch5 = ini_read_real("GRAPHICS", "move_dd_ch5", 1);
if (!ini_key_exists("GRAPHICS", "move_dd_ch5")) {
    ini_write_real("GRAPHICS", "move_dd_ch5", global.move_dd_ch5);
}

global.async_texture_loads = ini_read_real("GRAPHICS", "async_texture_loads", 0);
if (!ini_key_exists("GRAPHICS", "async_texture_loads")) {
    ini_write_real("GRAPHICS", "async_texture_loads", global.async_texture_loads);
}

global.dynamic_trees = ini_read_real("GRAPHICS", "dynamic_trees", 1);
if (!ini_key_exists("GRAPHICS", "dynamic_trees")) {
    ini_write_real("GRAPHICS", "dynamic_trees", global.dynamic_trees);
}

global.plat_shadow = ini_read_real("GRAPHICS", "plat_shadow", 1);
if (!ini_key_exists("GRAPHICS", "plat_shadow")) {
    ini_write_real("GRAPHICS", "plat_shadow", global.plat_shadow);
}

global.shake_random = ini_read_real("GRAPHICS", "shake_random", 0);
if (!ini_key_exists("GRAPHICS", "shake_random")) {
    ini_write_real("GRAPHICS", "shake_random", global.shake_random);
}

global.alt_attack_mode = ini_read_real("GAMEPLAY", "alt_attack_mode", 0);
if (!ini_key_exists("GAMEPLAY", "alt_attack_mode")) {
    ini_write_real("GAMEPLAY", "alt_attack_mode", global.alt_attack_mode);
}

global.debug = ini_read_real("DEBUG", "debug", 0);
if (!ini_key_exists("DEBUG", "debug")) {
    ini_write_real("DEBUG", "debug", global.debug);
}

global.debug_show_collisions = ini_read_real("DEBUG", "debug_show_collisions", 0);
if (!ini_key_exists("DEBUG", "debug_show_collisions")) {
    ini_write_real("DEBUG", "debug_show_collisions", global.debug_show_collisions);
}

ossafe_ini_close();

global.widescreen_mod_ver = "0.1.0-dev"

// So it doesnt crash on first frame
global._debugplus_chemg_x = 0;
global._debugplus_chemg_y = 0;
global._debugplus_counter = 0;

// For LW, the original values are hijacked since LW is 320x240
global._widescreen_width = global.widescreen_width;
global._widescreen_diff = global.widescreen_diff;
global._widescreen_half_diff = global.widescreen_half_diff;
global._widescreen_quarter_diff = global.widescreen_quarter_diff;

switch_to_lw = function() {
    global.widescreen_width = global._widescreen_width / 2;
    global.widescreen_diff = global._widescreen_diff / 2;
    global.widescreen_half_diff = global._widescreen_half_diff / 2;
    global.widescreen_quarter_diff = global._widescreen_quarter_diff / 2;
}

switch_to_dw = function() {
    global.widescreen_width = global._widescreen_width;
    global.widescreen_diff = global._widescreen_diff;
    global.widescreen_half_diff = global._widescreen_half_diff;
    global.widescreen_quarter_diff = global._widescreen_quarter_diff;
}

// We need to make sure that Draw_0 is drawn first
depth = 16000;

// TODO: We have to do this because some objects are created on entering a room and their Create events run before Room Start events
room_start_patch = function() {
    static rm = room_gms_debug_failsafe;

    if (rm != room) {
        // Set it and continue
        rm = room;
    }
    else {
        // Stop, we've already patched it.
        debug_message("obj_widescreen_manager.room_start_patch (Room Start event) called twice in " + room_get_name(room));
        if (!(global.chapter == 1 && instance_exists(obj_forestmaze_controller))) return;
    }

    var views_enabled = 0;
    for (var i = 0; i < 8; i++) {
        if (view_enabled && view_visible[i])
        {
            views_enabled++;
            var current_view_w = camera_get_view_width(view_camera[i]);
            var current_view_h = camera_get_view_height(view_camera[i]);
            // On some persistent rooms, the guard can fail to do its job, so we have another!
            var current_aspect = current_view_w / current_view_h;
            if (current_aspect == global.default_aspect) {
                camera_set_view_size(view_camera[i], current_view_w * global.widescreen_mult, current_view_h);
                view_wport[i] *= global.widescreen_mult;
            }
        }
    }

    if (views_enabled == 0) {
        debug_message(room_get_name(room) + " doesnt have any enabled/visible views, this will cause problems");
    }

    if (global.target_fps != 30) {
        game_set_speed(global.target_fps, gamespeed_fps);
        room_speed = global.target_fps;
    }
    
    // TODO: in room_field_start its quite obvious that the depth for this is wrong
    if (global.chapter == 1 && global.dynamic_trees) {
        var _layers = layer_get_all();
        
        for (var i = 0; i < array_length(_layers); i++) {
            var _lay_id = _layers[i];
            var _elements = layer_get_all_elements(_lay_id);
            
            for (var j = 0; j < array_length(_elements); j++) {
                var _el = _elements[j];
        
                if (layer_get_element_type(_el) == layerelementtype_tile) {
                    var _spr = layer_tile_get_sprite(_el);
        
                    if (_spr == bg_treetiles_new || _spr == bg_treetiles) {
                        var _xx = layer_tile_get_x(_el);
                        var _yy = layer_tile_get_y(_el);
                        var _depth = layer_get_depth(_lay_id);
        
                        var _inst = instance_create_depth(_xx, _yy, _depth, obj_blocktree_bg);
                        _inst.image_xscale = layer_tile_get_xscale(_el);
                        _inst.image_yscale = layer_tile_get_yscale(_el);
                        _inst.image_blend = layer_tile_get_blend(_el);
                        _inst.image_alpha = layer_tile_get_alpha(_el);
        
                        layer_tile_destroy(_el);
                    }
                }
            }
        }
    }

    // If mainchara's not here, center it ourselves
    // Or if we're in DW transition, the cutscene obj doesnt center so we do it ourselves
    // TODO: Maybe expand to obj_mainchara.cutscene, but that needs further testing
    var mainchara_not_exists = instance_exists(obj_dw_transition) || !(instance_exists(obj_mainchara) || (global.chapter >= 5 && instance_exists(obj_plat_camera)))
    if (mainchara_not_exists && /* If the camera has already been moved, dont do it ourselves */ raw_camerax() == 0 && raw_cameray() == 0) {
        if (camerawidth() > room_width) {
            camerax_set((room_width - camerawidth()) / 2);
        }
        if (cameraheight() > room_height) {
            cameray_set((room_height - cameraheight()) / 2);
        }
    }
}

last_darkzone = -1;

