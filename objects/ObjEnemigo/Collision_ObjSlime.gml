if (cooldown <= 0) {
    with (objetivo) {
        if (variable_instance_exists(id, "Def")) {
            // --- Tiene defensa (por ejemplo el jugador)
            Def -= other.ataque;
            if (Def <= 0) {
                vida -= other.ataque;
            }
        } else {
            // --- No tiene defensa (enemigo común)
            vida -= other.ataque;
        }

        if (vida <= 0) {
            instance_destroy();
        }
    }

    cooldown = 30; // 1 segundo entre ataques
}
