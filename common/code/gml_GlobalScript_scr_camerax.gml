function camerax(view_index = view_current) {
    return camera_get_view_x(view_camera[view_index]) + global.widescreen_half_diff;
}
