// Parámetros
ancho = 254;
alto = 43;  // ENTRE 43 y 44 Altura original del panel frontal
fondo = 5;  // Grosor del panel frontal
redondeo = 1.5;  // Redondeo más pequeño
$fn = 50;  // Número de segmentos para redondeos suaves

// Parámetros para rack de 10"
diametro_tornillo = 6.4;  // Para tornillo de 5mm (5.4mm de holgura)
distancia_borde = 10.5;   // Distancia desde el borde lateral
separacion_tornillos = 15.875;  // Separación entre tornillos (0.625" = 15.875mm)
longitud_agujero = 10;    // Longitud del agujero alargado (1cm)

// Parámetros para hueco bahia
ancho_m920q = 148;        // 179mm + 2mm de holgura
alto_m920q = 22;          // 37mm + 2mm de holgura
redondeo_m920q = 2;       // Redondeo para las esquinas del hueco

// Parámetros para la bandeja de apoyo
profundidad_bandeja = 55;  // 55mm de extensión hacia atrás
grosor_bandeja = 5;        // Grosor de la bandeja horizontal
inserto_sujeccion = 5.5;
// Módulo: bandeja y soportes laterales para M920q
module hueco_bahia() {
    translate([(ancho - ancho_m920q)/2, (alto - alto_m920q), 0]) {
        hull() {
            // Esquinas del rectángulo redondeado
            translate([redondeo_m920q, redondeo_m920q, 0])
                cylinder(h=fondo+profundidad_bandeja, r=redondeo_m920q);
            
            translate([ancho_m920q-redondeo_m920q, redondeo_m920q, 0])
                cylinder(h=fondo+profundidad_bandeja, r=redondeo_m920q);
            
            translate([redondeo_m920q, alto_m920q, 0])
                cylinder(h=fondo+profundidad_bandeja, r=redondeo_m920q);
            
            translate([ancho_m920q-redondeo_m920q, alto_m920q, 0])
                cylinder(h=fondo+profundidad_bandeja, r=redondeo_m920q);
        }
    }
}

module bandeja() {
    union() {
        //Parte baja
        translate([((ancho - ancho_m920q)/2)-grosor_bandeja, (alto - alto_m920q)-grosor_bandeja, 0]) {
            cube([ancho_m920q+grosor_bandeja*2, grosor_bandeja, profundidad_bandeja]);
        }
        // Lateral con 3 agujeros distribuidos uniformemente
        difference() {
            translate([((ancho - ancho_m920q)/2)-grosor_bandeja, (alto - alto_m920q)-grosor_bandeja, 0]) {
                cube([grosor_bandeja, alto_m920q + grosor_bandeja, profundidad_bandeja]);
            }
            
            // Primer agujero - a 1/4 de la profundidad
            translate([((ancho - ancho_m920q)/2)-grosor_bandeja-0.1, 
                      (alto - alto_m920q) + alto_m920q/2,  // Centrado en Y
                      profundidad_bandeja * 0.25]) {       // A 1/4 de la profundidad
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja+0.2, d=inserto_sujeccion);
            }
            
            // Segundo agujero - al centro de la profundidad
            translate([((ancho - ancho_m920q)/2)-grosor_bandeja-0.1, 
                      (alto - alto_m920q) + alto_m920q/2,  // Centrado en Y
                      profundidad_bandeja * 0.5]) {        // Al centro
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja+0.2, d=inserto_sujeccion);
            }
            
            // Tercer agujero - a 3/4 de la profundidad
            translate([((ancho - ancho_m920q)/2)-grosor_bandeja-0.1, 
                      (alto - alto_m920q) + alto_m920q/2,  // Centrado en Y
                      profundidad_bandeja * 0.75]) {       // A 3/4 de la profundidad
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja+0.2, d=inserto_sujeccion);
            }
        }
        //Otro lateral con 3 agujeros distribuidos uniformemente
        difference() {
            translate([((ancho + ancho_m920q)/2), (alto - alto_m920q)-grosor_bandeja, 0]) {
                cube([grosor_bandeja, alto_m920q + grosor_bandeja, profundidad_bandeja]);
            }
            
            // Primer agujero - a 1/4 de la profundidad
            translate([((ancho + ancho_m920q)/2)-0.1, 
                      (alto - alto_m920q) + alto_m920q/2,  // Centrado en Y
                      profundidad_bandeja * 0.25]) {       // A 1/4 de la profundidad
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja+0.2, d=inserto_sujeccion);
            }
            
            // Segundo agujero - al centro de la profundidad
            translate([((ancho + ancho_m920q)/2)-0.1, 
                      (alto - alto_m920q) + alto_m920q/2,  // Centrado en Y
                      profundidad_bandeja * 0.5]) {        // Al centro
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja+0.2, d=inserto_sujeccion);
            }
            
            // Tercer agujero - a 3/4 de la profundidad
            translate([((ancho + ancho_m920q)/2)-0.1, 
                      (alto - alto_m920q) + alto_m920q/2,  // Centrado en Y
                      profundidad_bandeja * 0.75]) {       // A 3/4 de la profundidad
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja+0.2, d=inserto_sujeccion);
            }
        }
    }
}

module anclaje() {
    difference() {
        union() {
            // Anclaje izquierdo
            translate([((ancho - ancho_m920q)/2)-(grosor_bandeja*4), alto - grosor_bandeja, 0]) {
                cube([grosor_bandeja*4, grosor_bandeja, grosor_bandeja*4]);
            }
            // Anclaje derecho
            translate([((ancho + ancho_m920q)/2)-(grosor_bandeja*0), alto - grosor_bandeja, 0]) {
                cube([grosor_bandeja*4, grosor_bandeja, grosor_bandeja*4]);
            }
        }
        
        // Agujero en anclaje izquierdo (centrado)
        translate([((ancho - ancho_m920q)/2)-(grosor_bandeja*2.5),  // Centro en X
                  alto - grosor_bandeja - 0.1,                       // Desde arriba
                  grosor_bandeja*2.5]) {                             // Centro en Z
            rotate([-90, 0, 0])
                cylinder(h=grosor_bandeja+0.2, d=inserto_sujeccion);
        }
        
        // Agujero en anclaje derecho (centrado)
        translate([((ancho + ancho_m920q)/2)+(grosor_bandeja*2.5),  // Centro en X
                  alto - grosor_bandeja - 0.1,                       // Desde arriba
                  grosor_bandeja*2.5]) {                             // Centro en Z
            rotate([-90, 0, 0])
                cylinder(h=grosor_bandeja+0.2, d=inserto_sujeccion);
        }
    }
}

// Módulo: agujero alargado individual
module agujero_alargado(x, y) {
    translate([x, y, -0.1]) {
        hull() {
            // Cilindro izquierdo del agujero alargado
            translate([-longitud_agujero/2, 0, 0])
                cylinder(h=fondo+0.2, d=diametro_tornillo);
            
            // Cilindro derecho del agujero alargado
            translate([longitud_agujero/2, 0, 0])
                cylinder(h=fondo+0.2, d=diametro_tornillo);
        }
    }
}

// Módulo: huecos para tornillos de rack
module huecos_rack() {
    // Huecos lado izquierdo (3 agujeros alargados)
    agujero_alargado(distancia_borde, alto/2 - separacion_tornillos);
    agujero_alargado(distancia_borde, alto/2);
    agujero_alargado(distancia_borde, alto/2 + separacion_tornillos);
    
    // Huecos lado derecho (3 agujeros alargados)
    agujero_alargado(ancho-distancia_borde, alto/2 - separacion_tornillos);
    agujero_alargado(ancho-distancia_borde, alto/2);
    agujero_alargado(ancho-distancia_borde, alto/2 + separacion_tornillos);
}

// Módulo: frontal externo con esquinas redondeadas
module frontal_externo() {
    union() {
        // Panel frontal principal
        difference() {
            hull() {
                // Esquina inferior izquierda
                translate([redondeo, redondeo, 0])
                    cylinder(h=fondo, r=redondeo);
                
                // Esquina inferior derecha
                translate([ancho-redondeo, redondeo, 0])
                    cylinder(h=fondo, r=redondeo);
                
                // Esquina superior izquierda
                translate([redondeo, alto-redondeo, 0])
                    cylinder(h=fondo, r=redondeo);
                
                // Esquina superior derecha
                translate([ancho-redondeo, alto-redondeo, 0])
                    cylinder(h=fondo, r=redondeo);
            }
            
            // Restar los huecos para tornillos
            huecos_rack();
            hueco_bahia();
        }
        bandeja();
        anclaje();
    }
}

// Llamada de prueba
frontal_externo();