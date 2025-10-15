var ancho = 5
var alto = 20; 
var x1 = 20;     
var y1 = 50;

var porcentaje = vida;


draw_set_color(c_red);
draw_rectangle(x1, y1, x1 + ancho, y1 + alto, false);

draw_set_color(c_lime);
draw_rectangle(x1, y1, x1 + (ancho * porcentaje), y1 + alto, false);

draw_set_color(c_white);
draw_text(x1 + 5, y1, "HP: " + string(vida));