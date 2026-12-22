if (scr_debug()) {
    // draw_set_font(fnt_comicsans);
    draw_set_colour(c_red);
    draw_set_font(fnt_small);

    var txt = "DELTARUNE Widescreen ver " + global.widescreen_mod_ver;
    txt += "\nChapter: " + string(global.chapter);
    txt += "\ndarkzone: " + string(global.darkzone);
    txt += "\ncamerax: " + string(camerax(0));
    txt += "\ncameray: " + string(cameray(0));
    txt += "\nraw_camerax: " + string(raw_camerax(0));
    txt += "\nraw_cameray: " + string(raw_cameray(0));
    txt += "\ncamerawidth: " + string(camerawidth(0));
    txt += "\ncameraheight: " + string(cameraheight(0));
    txt += "\nwidescreen_aspect: " + string(global.widescreen_aspect);
    var current_aspect = camerawidth(0) / cameraheight(0);
    txt += "\ncurrent_aspect: " + string(current_aspect);
    txt += "\nwidescreen_mult: " + string(global.widescreen_mult);
    txt += "\nwidescreen_div: " + string(global.widescreen_div);
    txt += "\nwidescreen_diff: " + string(global.widescreen_diff);
    if (variable_global_exists("menuno")) txt += "\nmenuno: " + string(global.menuno);
    if (instance_exists(obj_mainchara) && obj_mainchara.cutscene == 1) txt += "\n(is cutscene)";
    txt += "\nTarget FPS: " + string(global.target_fps);
    txt += "\nFPS: " + string(fps);

    scr_84_draw_text_outline(global._debugplus_chemg_x, global._debugplus_chemg_y + 16 + (8 * global._debugplus_counter), txt);

    _draw_64_obj_view_xoff = 0;

    with (all) {
        if (object_index == obj_widescreen_manager || scr_outside_camera_verbose(x, x, y, y, 0, 0)) continue; 
        
        var _cam = view_camera[0];
        var _cam_x = camera_get_view_x(_cam);
        var _cam_y = camera_get_view_y(_cam);
        var _cam_w = camera_get_view_width(_cam);
        var _cam_h = camera_get_view_height(_cam);
        
        var _gui_w = display_get_gui_width();
        var _gui_h = display_get_gui_height();

        var _gui_x = (x - _cam_x) * (_gui_w / _cam_w)
        var _gui_y = (y - _cam_y) * (_gui_h / _cam_h);
        
        var _gui_mx = (mouse_x - _cam_x) * (_gui_w / _cam_w);
        var _gui_my = (mouse_y - _cam_y) * (_gui_h / _cam_h);
        
        var mouse_collision = point_in_rectangle(_gui_mx, _gui_my, _gui_x - 5, _gui_y - 5, _gui_x + 5, _gui_y + 5);
        
        draw_set_color(sprite_index == -1 || !visible ? c_yellow : c_red);
        draw_rectangle(_gui_x - 5, _gui_y - 5, _gui_x + 5, _gui_y + 5, !mouse_collision);
        
        if (mouse_collision) {
            var _obj_name = object_get_name(object_index);
            var txt = _obj_name + " (index " + string(object_index) + ", " + string(id) + ")";
            txt += "\nx: " + string(x);
            txt += "\ny: " + string(y);

            draw_set_colour(#0f0f0f);
            draw_rectangle(_gui_x + obj_widescreen_manager._draw_64_obj_view_xoff + 10, _gui_y + 10, _gui_x + obj_widescreen_manager._draw_64_obj_view_xoff + string_width(txt) + 17.5, _gui_y + string_height(txt) + 17.5, false);
            draw_set_colour(#008fff);
            draw_rectangle(_gui_x + obj_widescreen_manager._draw_64_obj_view_xoff + 10, _gui_y + 10, _gui_x + obj_widescreen_manager._draw_64_obj_view_xoff + string_width(txt) + 17.5, _gui_y + string_height(txt) + 17.5, true);
            draw_set_colour(c_white);
            draw_text(_gui_x + obj_widescreen_manager._draw_64_obj_view_xoff + 15, _gui_y + 15, txt);
            obj_widescreen_manager._draw_64_obj_view_xoff += string_width(txt) + 15;
        }
    }

    var _cam = view_camera[0];
    var _cam_x = camera_get_view_x(_cam);
    var _cam_y = camera_get_view_y(_cam);
    var _cam_w = camera_get_view_width(_cam);
    var _cam_h = camera_get_view_height(_cam);

    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();

    var magicx = (_gui_w / _cam_w);
    var magicy = (_gui_h / _cam_h);
    var _gui_mx = (mouse_x + 1 - _cam_x) * magicx;
    var _gui_my = (mouse_y + 1 -_cam_y) * magicy;
    
    draw_set_colour(c_lime);
    // TODO: Does this need to be averaged. (the outline)
    // Probably not.
    d_rectangle_outlined(-_cam_x * magicx, -_cam_y * magicy, (room_width - _cam_x) * magicx, (room_height - _cam_y) * magicy, (magicx + magicy) / 2);
    draw_sprite_ext(spr_maus_cursor, 0, _gui_mx, _gui_my, magicx / 2, magicy / 2, 0, c_white, 1);
}
