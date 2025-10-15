
// MOVIMIENTO + IA DE ATAQUE + PATRULLA + COLISIÓN


var _subPixel = 0.5;

// 1. BUSCAR OBJETIVO (jugador o enemigos de otro team)
distancia_minima = 200;
objetivo = noone;

//Priorizar jugador 
if (instance_exists(ObjCharacter)) {
    var dist_jugador = point_distance(x, y, ObjCharacter.x, ObjCharacter.y);
    if (dist_jugador < distancia_minima && dist_jugador < 300) { // rango de detección
        distancia_minima = dist_jugador;
        objetivo = ObjCharacter;
    }
}

// Buscar ObjEnemigo de otro team 
var cnt = instance_number(ObjEnemigo);
for (var i = 0; i < cnt; i++) {
    var inst = instance_find(ObjEnemigo, i);
    if (inst != id && inst.team != team && inst.team != 0) {
        var dist = point_distance(x, y, inst.x, inst.y);
        if (dist < distancia_minima && dist < 300) {
            distancia_minima = dist;
            objetivo = inst;
        }
    }
}

// Buscar ObjSlime de otro team 
cnt = instance_number(ObjSlime);
for (i = 0; i < cnt; i++) {
    var inst = instance_find(ObjSlime, i);
    if (inst != id && inst.team != team && inst.team != 0) {
        var dist = point_distance(x, y, inst.x, inst.y);
        if (dist < distancia_minima && dist < 300) {
            distancia_minima = dist;
            objetivo = inst;
        }
    }
}


//2. MOVERSE O ATACAR

if (objetivo != noone && instance_exists(objetivo)) {
    var dist = point_distance(x, y, objetivo.x, objetivo.y);
    var dir = point_direction(x, y, objetivo.x, objetivo.y);

    if (dist > rango_ataque) {
        // MOVERSE HACIA EL OBJETIVO
        xspd = lengthdir_x(movespd, dir);
        moveDir = dir;
    } else {
        // ATAQUE CON COOLDOWN
        xspd = 0;
        if (cooldown <= 0) {
            with (objetivo) {
                if (variable_instance_exists(id, "Def")) {
                    Def -= other.ataque;
                    if (Def <= 0) vida -= other.ataque;
                } else if (variable_instance_exists(id, "vida")) {
                    vida -= other.ataque;
                }
                if (vida <= 0) instance_destroy();
            }
            cooldown = 30; // 1 segundo entre ataques
        }
    }
} else {

    // 3. PATRULLA ALEATORIA

    tiempo_random--;
    xspd = lengthdir_x(movespd * 0.5, dir_random);

    if (tiempo_random <= 0) {
        dir_random = irandom_range(0, 359);
        tiempo_random = irandom_range(60, 180);
    }
}
// 4. COLISIÓN CON PAREDES (ObjWall)
if (place_meeting(x + xspd, y, ObjWall)) {
    moveDir = moveDir * -1;
    var pixelcheck = _subPixel * sign(xspd);
    while (!place_meeting(x + pixelcheck, y, ObjWall)) {
        x += pixelcheck;
    }
    xspd = 0;
}

x += xspd;


// 5. COOLDOWN DEL ATAQUE

if (cooldown > 0) cooldown--;
