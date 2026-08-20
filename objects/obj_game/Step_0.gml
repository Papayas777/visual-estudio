if (keyboard_check_pressed(vk_escape)) game_end();

if (game_state == "world") {
    if (dialogue_active) {
        if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)) advance_dialogue();
        exit;
    }

    var _dx = keyboard_check(vk_right) - keyboard_check(vk_left);
    var _dy = keyboard_check(vk_down) - keyboard_check(vk_up);
    if (_dx != 0 || _dy != 0) {
        var _len = max(1, point_distance(0, 0, _dx, _dy));
        player_x += (_dx / _len) * player_speed;
        player_y += (_dy / _len) * player_speed;
    }
    player_x = clamp(player_x, 54, room_width - 54);
    player_y = clamp(player_y, 132, room_height - 96);

    if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)) {
        if (point_distance(player_x, player_y, 700, 260) < 90) {
            start_dialogue([
                "RALSEI? No... not quite.",
                "A small lantern hums: \"Every story leaves an echo.\"",
                "You feel a familiar warmth in the dark."
            ]);
        } else if (point_distance(player_x, player_y, 480, 175) < 80) {
            start_dialogue([
                "The doorway is sealed by a red SOUL.",
                "Something on the other side wants to be remembered."
            ]);
        } else if (point_distance(player_x, player_y, 480, 390) < 100) {
            start_battle();
        }
    }
}

if (game_state == "battle") {
    if (keyboard_check_pressed(vk_left)) battle_choice = max(0, battle_choice - 1);
    if (keyboard_check_pressed(vk_right)) battle_choice = min(array_length(battle_menu) - 1, battle_choice + 1);
    if (keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter)) {
        if (battle_choice == 0) {
            enemy_hp -= 12;
            message = "You strike the echo. It remembers pain.";
        } else if (battle_choice == 1) {
            enemy_hp -= 4;
            message = "ACT: You listen. The echo grows uncertain.";
        } else if (battle_choice == 2) {
            hp = min(max_hp, hp + 8);
            message = "You use a Glowberry. HP restored.";
        } else {
            if (enemy_hp <= 18) {
                end_battle(true);
                exit;
            }
            message = "The echo is not ready to be spared.";
        }
        if (enemy_hp <= 0) {
            end_battle(false);
            exit;
        }
        enemy_turn++;
        if (battle_choice != 2) hp = max(0, hp - 3);
        if (hp <= 0) {
            hp = max_hp;
            game_state = "world";
            message = "Your SOUL returns to the last light.";
        }
    }
}

if (room_flash > 0) room_flash--;
