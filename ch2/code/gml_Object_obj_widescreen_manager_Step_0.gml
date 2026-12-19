if (global.darkzone != last_darkzone) {
    last_darkzone = global.darkzone;
    (last_darkzone == 1 ? switch_to_dw : switch_to_lw)()
}