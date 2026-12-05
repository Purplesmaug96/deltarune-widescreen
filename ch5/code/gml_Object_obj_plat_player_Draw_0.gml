var _xx = x;
var _yy = y;
if (shake > 0)
{
    x += irandom_range(-shake, shake);
    y += irandom_range(-shake, shake);
}
x = round(x - (sprite_offset_x * image_xscale));
y = round(y - (sprite_offset_y * image_yscale));
if (!targetmode && instance_number(obj_plat_follower) == 0 && !static_dash)
{
    scr_afterimage_color(3, 3, 0.09, 0x800080);
}
var _outline_c = 255;
var _outline_alpha = outline_alpha;
if (blue_outline)
{
    _outline_c = merge_color(c_aqua, c_white, 0.8 + (sin(current_time / 100) * 0.2));
    _outline_alpha = 1;
}
if (parry > 0)
{
    _outline_c = 0xFFFF00;
    if ((parry div 2) == 0)
    {
        _outline_c = 0xFFFFFF;
    }
}
if (instance_exists(obj_dw_flowerydash))
{
    outline_alpha = 0;
    parry = false;
    blue_outline = false;
}
if ((outline_alpha > 0 || parry || blue_outline) && player_visible && (!targetmode || blue_outline))
{
    var _alpha = outline_alpha;
    if (parry)
    {
        _alpha = 1;
    }
    if (blue_outline)
    {
        _alpha = 1;
        if (targetindex == -1)
        {
            _outline_c = merge_color(c_aqua, c_black, 0.6 + (sin(current_time / 200) * 0.2));
        }
    }
    scr_draw_outline(2, _outline_c, _alpha);
}
if (dashing || dashing_end)
{
}
if (petaldrain)
{
    _outline_c = 0x800080;
    switch (petaldrain % 4)
    {
        default:
            _outline_c = 0x800080;
            break;
        case 1:
            _outline_c = 0xFF00FF;
            break;
        case 2:
            _outline_c = 0x0000FF;
            break;
        case 3:
            _outline_c = 0xFFFFFF;
            break;
        case 4:
            _outline_c = 0x0000FF;
            break;
        case 5:
            _outline_c = 0xFF00FF;
            break;
    }
    scr_draw_outline(2, _outline_c, 1);
}
if (parry > 0)
{
    image_blend = c_aqua;
    parry--;
}
else
{
    image_blend = c_white;
}
if (player_visible)
{
    if (global.plat_shadow) {
        // TODO: is using gravity the best solution
        if (gravity != 0) {
            shad_outline_strength += 0.2;
        }
        else {
            shad_outline_strength -= 0.2;
        }
        shad_outline_strength = clamp(shad_outline_strength, 0, 1);

        var shad_x = x;
        var shad_y = bbox_bottom;
        var shad_w = 40;
        var shad_h = 10;

        var shad_draw = !targetmode;
        if (shad_outline_strength != 0) {
            var _cx1 = shad_x;
            var _cy1 = shad_y;
            var _cx2 = shad_x;
            var _cy2 = shad_y + (cameraheight() - (shad_y - raw_cameray()));
            var hit = collision_line(_cx1, _cy1, _cx2, _cy2, obj_plat_floor, false, false);
            var thing = obj_plat_floor;
            if (hit == noone) {
                hit = collision_line(_cx1, _cy1, _cx2, _cy2, obj_plat_player.ground, false, false);
                thing = obj_plat_player.ground
            }

            if (hit != noone) {
                // TODO: put this somewhere better
                // Thanks, YellowAfterLife!
                function collision_line_point(x1, y1, x2, y2, obj, prec, notme) {
                    var rr = collision_line(x1, y1, x2, y2, obj, prec, notme);
                    var rx = x2;
                    var ry = y2;
                    if (rr != noone) {
                        var p0 = 0;
                        var p1 = 1;
                        repeat (ceil(log2(point_distance(x1, y1, x2, y2))) + 1) {
                            var np = p0 + (p1 - p0) * 0.5;
                            var nx = x1 + (x2 - x1) * np;
                            var ny = y1 + (y2 - y1) * np;
                            var px = x1 + (x2 - x1) * p0;
                            var py = y1 + (y2 - y1) * p0;
                            var nr = collision_line(px, py, nx, ny, obj, prec, notme);
                            if (nr != noone) {
                                rr = nr;
                                rx = nx;
                                ry = ny;
                                p1 = np;
                            } else p0 = np;
                        }
                    }
                    return [rr, rx, ry];
                }
                var hitpos = collision_line_point(_cx1, _cy1, _cx2, _cy2, thing, false, false);
                shad_y = hitpos[2]; // ry
            }
            else {
                shad_draw = false;
            }
        }

        if (shad_draw) {
            draw_set_colour(c_black);
            draw_set_alpha(0.5);
            draw_ellipse(shad_x - (shad_w / 2), shad_y - (shad_h / 2), shad_x + (shad_w / 2), shad_y + (shad_h / 2), false);
    
            if (shad_outline_strength != 0) {
                var x1 = shad_x - (shad_w / 2);
                var y1 = shad_y - (shad_h / 2);
    
                var thickness = 2 * global.native_res_mult;
                if (!surface_exists(shad_outline_surf)) {
                    var x2 = shad_x + (shad_w / 2);
                    var y2 = shad_y + (shad_h / 2);
    
                    // Create a temporary surface sized to fit the ellipse plus its outline width
                    var surf_w = (shad_w + (thickness * 2)) * global.native_res_mult;
                    var surf_h = (shad_h + (thickness * 2)) * global.native_res_mult;
                    shad_outline_surf = surface_create(surf_w, surf_h);
    
                    surface_set_target(shad_outline_surf);
                    draw_clear_alpha(c_black, 0); // Clear the surface to fully transparent
    
                    // Local coordinates inside the surface
                    var lx1 = thickness * global.native_res_mult;
                    var ly1 = thickness * global.native_res_mult;
                    var lx2 = surf_w - thickness * global.native_res_mult;
                    var ly2 = surf_h - thickness * global.native_res_mult;
    
                    // 1. Draw the outer filled ellipse
                    draw_set_colour(c_yellow);
                    draw_set_alpha(1);
                    draw_ellipse(lx1, ly1, lx2, ly2, false);
    
                    // 2. Cut out the center to make it transparent
                    gpu_set_blendmode(bm_subtract);
                    draw_ellipse(lx1 + thickness, ly1 + thickness, lx2 - thickness, ly2 - thickness, false);
                    gpu_set_blendmode(bm_normal);
    
                    surface_reset_target();
                }
                draw_surface_ext(shad_outline_surf, x1 - thickness, y1 - thickness, global.native_res_div, global.native_res_div, 0, c_white, shad_outline_strength);
            }
    
            draw_set_colour(c_white);
            draw_set_alpha(1);
        }
    }
    draw_self();
}
surf_scroll += 0.5;
var _static = false;
if (hurt)
{
    _static = true;
}
var _alph_change = 0.5;
if (_static)
{
    lightning_alpha += _alph_change;
    surf_scroll += 0.5;
}
else
{
    lightning_alpha -= _alph_change;
}
lightning_alpha = clamp(lightning_alpha, 0, outline_alpha);
if (surf_scroll >= 64)
{
    surf_scroll -= 64;
}
surf_frame += surf_framespeed;
if (surf_frame > 3)
{
    surf_frame = 0;
}
if ((_outline_alpha > 0 || _static) && player_visible && !targetmode)
{
    var _sgn = sign(image_xscale);
    var _xoff = sprite_get_xoffset(sprite_index);
    var _yoff = sprite_get_yoffset(sprite_index);
    if (!surface_exists(surf))
    {
        surf = surface_create(104, 100);
    }
    surface_set_target(surf);
    draw_clear_alpha(c_black, 0);
    var render_anchor_x = 52;
    var render_anchor_y = 52;
    draw_sprite_ext(sprite_index, image_index, render_anchor_x, render_anchor_y, _sgn, 1, image_angle, image_blend, image_alpha);
    gpu_set_colorwriteenable(1, 1, 1, 0);
    if (outline_alpha > 0)
    {
        draw_sprite_tiled_ext(spr_plat_heartmode_texture, 0, render_anchor_x - surf_scroll, render_anchor_y - surf_scroll, 1, 1, c_white, outline_alpha);
    }
    if (lightning_alpha > 0)
    {
        draw_sprite_tiled_ext(spr_plat_heartmode_texture_red, surf_frame, render_anchor_x - surf_scroll, render_anchor_y - surf_scroll, 1, 1, c_white, lightning_alpha);
    }
    gpu_set_colorwriteenable(1, 1, 1, 1);
    surface_reset_target();

    draw_surface_ext(surf, round(x - (render_anchor_x * 2)), round(y - (render_anchor_y * 2)), 2, image_yscale, image_angle, image_blend, image_alpha);
}
var _meter_radius = 50;
var _meter_thickness = 3;
if (jumphovering)
{
    draw_circular_bar(x, y, jumphover_meter, jumphover_max, 255, _meter_radius, 1, _meter_thickness);
}
else
{
    var _max = jumphover_chargevfx_max;
    var _color = make_color_rgb(255 * (jumphover_chargevfx / _max), 255 * ((_max - jumphover_chargevfx) / _max), 0);
    if (jumphover_chargevfx > 0)
    {
        draw_circular_bar(x, y, _max - jumphover_chargevfx, _max, _color, _meter_radius, 1, _meter_thickness);
    }
    else if (jumphover_chargevfx_white > 0)
    {
        _color = 0xFFFFFF;
        draw_circular_bar(x, y, _max, _max, _color, _meter_radius, jumphover_chargevfx_white / jumphover_chargevfx_whitemax, _meter_thickness);
        jumphover_chargevfx_white--;
    }
}
var _show_heart = false;
var _bullet = instance_nearest(x, y, obj_plat_bullet);
if (_bullet != -4)
{
    if (point_distance(x, y, _bullet.x, _bullet.y) < 240)
    {
        _show_heart = true;
    }
}
if (jumphovering)
{
    _show_heart = true;
}
if (_show_heart)
{
    heart_mode = 1;
}
else
{
    heart_mode = 0;
}
if (!targetmode)
{
    var _x_origin, _y_origin;
    with (heart)
    {
        _x_origin = owner.x - 10;
        _y_origin = (owner.y - 10) + 6;
        if (fixate)
        {
            x = _x_origin + other.heart_xoffset;
            y = _y_origin + other.heart_yoffset;
        }
    }
    draw_set_color(c_red);
    d_line_width(_x_origin + 10, _y_origin + 10, heart.x + 10, heart.y + 10, 2);
    draw_set_color(c_white);
}
x = _xx;
y = _yy;
if (show_toggles)
{
    scr_get_vxy(0);
    draw_set_color(c_white);
    draw_set_font(fnt_main);
    draw_set_halign(fa_left);
    draw_set_alpha(0.75);
    draw_set_font(fnt_mainbig);
    draw_set_halign(fa_right);
    draw_text((vx + vw) - 16, vy + 16, "hurt count: " + string(hurt_counter));
    draw_set_alpha(1);
}
draw_set_halign(fa_left);
