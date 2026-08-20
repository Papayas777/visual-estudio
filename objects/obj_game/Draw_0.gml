draw_set_color(make_color_rgb(12, 10, 24));
draw_rectangle(0, 0, room_width, room_height, false);

if (game_state == "world") {
    draw_set_color(make_color_rgb(34, 28, 62));
    draw_rectangle(28, 106, room_width - 28, room_height - 48, false);
    draw_set_color(make_color_rgb(74, 57, 112));
    draw_rectangle(42, 120, room_width - 42, room_height - 62, false);
    draw_set_color(make_color_rgb(23, 19, 45));
    draw_rectangle(42, 326, room_width - 42, room_height - 62, false);

    draw_set_color(make_color_rgb(238, 203, 96));
    draw_rectangle(458, 152, 502, 198, false);
    draw_set_color(make_color_rgb(255, 240, 163));
    draw_circle(480, 175, 10, false);
    draw_set_color(make_color_rgb(255, 60, 105));
    draw_circle(480, 390, 22, false);
    draw_set_color(make_color_rgb(255, 120, 160));
    draw_circle(480, 390, 9, false);

    draw_set_color(make_color_rgb(108, 213, 171));
    draw_circle(700, 248, 29, false);
    draw_set_color(make_color_rgb(30, 24, 56));
    draw_circle(690, 243, 4, false);
    draw_circle(710, 243, 4, false);
    draw_set_color(c_white);
    draw_text(674, 284, "LANTERN");

    draw_set_color(make_color_rgb(255, 70, 130));
    draw_circle(player_x, player_y, 12, false);
    draw_set_color(c_white);
    draw_text(48, 38, "DELTARUNE: ECHOES");
    draw_text(48, 66, "ARROWS: MOVE   Z / ENTER: INTERACT");
    draw_text(room_width - 210, 38, "HP " + string(hp) + "/" + string(max_hp) + "   G " + string(gold));

    if (message != "") {
        draw_set_color(make_color_rgb(8, 7, 16));
        draw_rectangle(40, room_height - 45, room_width - 40, room_height - 12, false);
        draw_set_color(c_white);
        draw_text(56, room_height - 38, message);
    }

    if (dialogue_active) {
        draw_set_color(c_black);
        draw_rectangle(80, 340, room_width - 80, 500, false);
        draw_set_color(c_white);
        draw_rectangle(80, 340, room_width - 80, 500, true);
        draw_set_color(c_white);
        draw_text(108, 370, dialogue[dialogue_index]);
        draw_set_color(make_color_rgb(255, 220, 90));
        draw_text(room_width - 180, 466, "Z: CONTINUE");
    }
} else {
    draw_set_color(make_color_rgb(8, 7, 16));
    draw_rectangle(28, 28, room_width - 28, room_height - 28, false);
    draw_set_color(c_white);
    draw_center(enemy_name, room_width / 2, 90, 24);
    draw_set_color(make_color_rgb(170, 100, 190));
    draw_circle(room_width / 2, 175, 48 + sin(current_time / 250) * 4, true);
    draw_set_color(make_color_rgb(25, 20, 40));
    draw_circle(room_width / 2, 175, 30, true);
    draw_set_color(c_white);
    draw_text(80, 280, message);
    draw_set_color(make_color_rgb(80, 35, 60));
    draw_rectangle(80, 320, 350, 338, false);
    draw_set_color(make_color_rgb(237, 75, 125));
    draw_rectangle(80, 320, 80 + (270 * enemy_hp / enemy_max_hp), 338, false);
    draw_set_color(c_white);
    draw_text(80, 350, "HP " + string(hp) + "/" + string(max_hp));
    for (var _i = 0; _i < array_length(battle_menu); _i++) {
        var _x = 110 + _i * 190;
        draw_set_color(_i == battle_choice ? make_color_rgb(255, 225, 90) : c_white);
        draw_rectangle(_x - 8, 440, _x + 138, 480, true);
        draw_set_color(c_black);
        draw_text(_x + 10, 450, battle_menu[_i]);
    }
    draw_set_color(c_white);
    draw_text(80, 398, "Choose an action. The echo answers every choice.");
}
