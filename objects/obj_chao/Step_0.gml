if (trocar_sprite) {
    if (estado == 0) {
        sprite_index = spt_chao2;
        estado = 1;
    } else {
        sprite_index = spt_chao1;
        estado = 0;
    }
    trocar_sprite = false; // reseta o gatilho
}