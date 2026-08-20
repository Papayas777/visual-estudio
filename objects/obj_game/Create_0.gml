game_state = "world";
player_x = 180;
player_y = 310;
player_speed = 3;
dialogue = [];
dialogue_index = 0;
dialogue_active = false;
message = "The Echoes are listening.";
enemy_name = "THE ECHO";
enemy_hp = 48;
enemy_max_hp = 48;
enemy_turn = 0;
battle_choice = 0;
battle_menu = ["FIGHT", "ACT", "ITEM", "MERCY"];
gold = 0;
hp = 20;
max_hp = 20;
room_flash = 0;

function start_dialogue(_lines) {
    dialogue = _lines;
    dialogue_index = 0;
    dialogue_active = true;
}

function start_battle() {
    game_state = "battle";
    enemy_hp = enemy_max_hp;
    enemy_turn = 0;
    battle_choice = 0;
    message = "A forgotten voice blocks the way.";
}

function advance_dialogue() {
    if (dialogue_index < array_length(dialogue) - 1) {
        dialogue_index++;
    } else {
        dialogue_active = false;
    }
}

function end_battle(_spared) {
    game_state = "world";
    player_x = 180;
    player_y = 310;
    gold += _spared ? 12 : 20;
    message = _spared ? "The Echo fades, grateful." : "The Echo breaks into quiet sparks.";
}

function draw_center(_text, _x, _y, _size) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_font(-1);
    draw_set_color(c_white);
    draw_text_transformed(_x, _y, _text, _size / 16, _size / 16, 0);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
