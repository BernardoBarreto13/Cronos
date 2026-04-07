

/// --- INPUT HORIZONTAL
var hsp = 0;
if (keyboard_check(ord("A"))) hsp = -spd;
if (keyboard_check(ord("D"))) hsp = spd;

/// --- GRAVIDADE
vsp += grav;

/// --- CHECAR SE ESTÁ NO CHÃO
var on_floor = false;
for (var i = 0; i < array_length(floor_objects); i++) {
    if (place_meeting(x, y + 1, floor_objects[i])) {
        on_floor = true;
        break;
    }
}

/// --- PULO
if (keyboard_check_pressed(ord("W")) && on_floor) {
    vsp = jmp;
}

/// --- MOVIMENTO E COLISÃO HORIZONTAL
x += hsp;
var collided_x = false;
for (var i = 0; i < array_length(floor_objects); i++) {
    if (place_meeting(x, y, floor_objects[i])) {
        collided_x = true;
        // volta o player 1 pixel por vez até não colidir
        while (place_meeting(x, y, floor_objects[i])) {
            x -= sign(hsp);
        }
    }
}

/// --- MOVIMENTO E COLISÃO VERTICAL
y += vsp;
var collided_y = false;
for (var i = 0; i < array_length(floor_objects); i++) {
    if (place_meeting(x, y, floor_objects[i])) {
        collided_y = true;
        while (place_meeting(x, y, floor_objects[i])) {
            y -= sign(vsp);
        }
        vsp = 0; // reseta a velocidade vertical quando encosta
    }
}

// Step
if (place_meeting(x, y+1, obj_chao)) {
    // está no chão
    if (no_ar) {
        // acabou de aterrissar!
        var chao = instance_place(x, y+1, obj_chao);
        if (chao != noone) {
            chao.trocar_sprite = true; // avisa o chão para mudar
        }
    }
    no_ar = false;
} else {
    // está no ar
    no_ar = true;
}

