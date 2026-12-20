var xx = raw_camerax();
var yy = raw_cameray();
var ww = camerawidth();
var hh = cameraheight();

var tile_size = 40;
var fade_size = 2;
var fade_width = tile_size * fade_size;

var c1 = xx < 0;
var c2 = yy < 0;
var c3 = (xx + ww) > room_width;
var c4 = (yy + hh) > room_height;

if (c1 || c2 || c3 || c4) {
    var fade;
    switch (room) {
        // TODO: Find a way to auto-detect this?
        case room_krisroom:
        case room_torbathroom:
        case room_alphysclass:
        case room_torielclass:
        case room_school_unusedroom:
            fade = false;
            break;
        default:
            fade = true;
            break;
    }

    switch (global.chapter) {
        case 1:
            switch (room) {
                case room_cc_throneroom:
                    fade = false;
                case room_cc_fountain:
                    fade = false;
                case room_myroom_dark:
                    fade = false;
            }
        case 2:
            // If obj_parallaxer_cyber(_2) exists, we have a background that this would draw over (bad)
            if (instance_exists(obj_parallaxer_cyber) || instance_exists(obj_parallaxer_cyber_2)) {
                exit;
            }
    }

    if (string_starts_with(room_get_name(room), "room_shop")) {
        exit;
    }

    if (fade) {
        if (c1) {
            var fl = max(xx, -fade_width);
            if (xx < fl) {
                d_rectangle_colour_alpha(xx, yy, fl, yy + hh, c_black, c_black, c_black, c_black, 1, 1, 1, 1, false);
            }
            d_rectangle_colour_alpha(fl, yy, 0, yy + hh, c_black, c_black, c_black, c_black, 1, 0, 0, 1, false);
        }
        if (c2) {
            var ft = max(yy, -fade_width);
            if (yy < ft) {
                d_rectangle_colour_alpha(xx, yy, xx + ww, ft, c_black, c_black, c_black, c_black, 1, 1, 1, 1, false);
            }
            d_rectangle_colour_alpha(xx, ft, xx + ww, 0, c_black, c_black, c_black, c_black, 1, 1, 0, 0, false);
        }
        if (c3) {
            var fr = min(xx + ww, room_width + fade_width);
            if (fr < xx + ww) {
                d_rectangle_colour_alpha(fr, yy, xx + ww, yy + hh, c_black, c_black, c_black, c_black, 1, 1, 1, 1, false);
            }
            d_rectangle_colour_alpha(room_width, yy, fr, yy + hh, c_black, c_black, c_black, c_black, 0, 1, 1, 0, false);
        }
        if (c4) {
            var fb = min(yy + hh, room_height + fade_width);
            if (fb < yy + hh) {
                d_rectangle_colour_alpha(xx, fb, xx + ww, yy + hh, c_black, c_black, c_black, c_black, 1, 1, 1, 1, false);
            }
            d_rectangle_colour_alpha(xx, room_height, xx + ww, fb, c_black, c_black, c_black, c_black, 0, 0, 1, 1, false);
        }
    } else {
        draw_set_colour(c_black);
        if (c1) {
            d_rectangle(xx, yy, 0, yy + hh, false);
        }
        if (c2) {
            d_rectangle(xx, yy, xx + ww, 0,  false);
        }
        if (c3) {
            d_rectangle(room_width, yy, xx + ww, yy + hh, false);
        }
        if (c4) {
            d_rectangle(xx, room_height, xx + ww, yy + hh,  false);
        }
    }
}
