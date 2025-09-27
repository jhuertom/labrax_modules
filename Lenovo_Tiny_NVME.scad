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

// Parámetros para hueco Lenovo M920q
posicion_m920q = 25;      // Posición desde el borde izquierdo
ancho_m920q = 180;        // 179mm + 2mm de holgura
alto_m920q = 37;          // 37mm + 2mm de holgura
redondeo_m920q = 2;       // Redondeo para las esquinas del hueco

// Parámetros para la bandeja de apoyo
profundidad_bandeja = 55;  // 55mm de extensión hacia atrás
grosor_bandeja = 5;        // Grosor de la bandeja horizontal

// PARÁMETROS PARA EL AGUJERO KEYSTONE
keystone_ancho = 15.7;     // 14.5 original
keystone_alto = 16.7;      // 16 original
keystone_extension = 3.7;  // Extensión superior para la pestaña
keystone_extension_ancho = 10.7;  // Ancho de la extensión de la pestaña
inserto_sujeccion = 5.5;
// Posición del agujero
keystone_x = posicion_m920q + ancho_m920q + grosor_bandeja*1.5;
keystone_y = alto/2 - keystone_alto/2;

// Módulo Keystone con forma de pestaña
module hueco_keystone() {
    planeZ =  2.5;  // cara superior del cuerpo principal

    translate([0,0,planeZ])
        mirror([0,0,1])
        translate([0,0,-planeZ]) {

        union() {
            // Cuerpo principal del keystone
            translate([keystone_x, keystone_y, -0.1]) {
                cube([keystone_ancho, keystone_alto, fondo + 0.2]);
            }
            // Extensión superior para la pestaña
            translate([keystone_x + (keystone_ancho - keystone_extension_ancho)/2, 
                       keystone_y + keystone_alto, -0.1]) {
                cube([keystone_extension_ancho, keystone_extension, fondo + 0.2]);
            }
            // Rebaje trasero para que la pestaña pueda expandirse (aumentado)
            translate([keystone_x + (keystone_ancho - keystone_extension_ancho)/2 - 1, 
                       keystone_y + keystone_alto - 1, fondo - 3]) {
                cube([keystone_extension_ancho + 2, keystone_extension + 3, 3.1]);
            }
            
            // Biselado frontal para facilitar inserción (cuerpo principal)
            translate([keystone_x - 0.5, keystone_y - 0.5, -0.1]) {
                cube([keystone_ancho + 1, keystone_alto + 1, 1]);
            }
            // Biselado frontal para extensión de pestaña
            translate([keystone_x + (keystone_ancho - keystone_extension_ancho)/2 - 0.3, 
                       keystone_y + keystone_alto - 0.3, -0.1]) {
                cube([keystone_extension_ancho + 0.6, keystone_extension + 0.6, 1]);
            }
        }
    }
}


// Módulo: bandeja y soportes laterales para M920q
module bandeja_apoyo() {
    union() {
        // Bandeja superior que se extiende X mm hacia adentro del rack (eje Z)
        translate([posicion_m920q - grosor_bandeja, alto - grosor_bandeja, 0]) {
            cube([ancho_m920q + grosor_bandeja*2, grosor_bandeja, profundidad_bandeja-35]);
        }
        // Bandeja inferior que se extiende 55mm hacia adentro del rack (eje Z)
        difference() {
            translate([posicion_m920q, 0, 0]) {
                cube([ancho_m920q, grosor_bandeja, profundidad_bandeja]);
            }
            translate([posicion_m920q + ancho_m920q - 20 - 45, 0, 30]) {
                cube([45, grosor_bandeja, profundidad_bandeja]);
            }
        }
        alto_pared = (alto - alto_m920q)/2 + alto_m920q;
        // Pared lateral izquierda (vertical)
        difference() {
            translate([posicion_m920q - grosor_bandeja, 0, 0]) {
                cube([grosor_bandeja, alto_pared, profundidad_bandeja]);
            }
            translate([posicion_m920q - grosor_bandeja,
                       alto_pared + grosor_bandeja,
                       15])
                rotate([45,0,0])
                    cube([grosor_bandeja,
                          alto_pared,
                          profundidad_bandeja*1.5]);
            //Agujeros insertos
            translate([posicion_m920q - grosor_bandeja, 9, 15]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja, d=inserto_sujeccion);
            }
            translate([posicion_m920q - grosor_bandeja, 21, 25]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja, d=inserto_sujeccion);
            }
            translate([posicion_m920q - grosor_bandeja, 33, 15]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja, d=inserto_sujeccion);
            }
            translate([posicion_m920q - grosor_bandeja, 9, 35]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja, d=inserto_sujeccion);
            }
        }
        // Pared lateral derecha (vertical)
        
        difference() {
            // pared completa
            translate([posicion_m920q + ancho_m920q, 0, 0])
                cube([grosor_bandeja, alto_pared, profundidad_bandeja]);

            // bisel: cubo grande, rotado 45°, alineado con la arista superior-frontal
            translate([posicion_m920q + ancho_m920q,
                       alto_pared + grosor_bandeja,
                       15])
                rotate([45,0,0])
                    cube([grosor_bandeja,
                          alto_pared,
                          profundidad_bandeja*1.5]);
            //Agujeros insertos
            translate([posicion_m920q + ancho_m920q, 9, 15]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja, d=inserto_sujeccion);
            }
            translate([posicion_m920q + ancho_m920q, 21, 25]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja, d=inserto_sujeccion);
            }
            translate([posicion_m920q + ancho_m920q, 33, 15]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja, d=inserto_sujeccion);
            }
            translate([posicion_m920q + ancho_m920q, 9, 35]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_bandeja, d=inserto_sujeccion);
            }
        }  
    }
}

// Módulo: hueco para Lenovo M920q
module hueco_m920q() {
    translate([posicion_m920q, (alto - alto_m920q)/2, -0.1]) {
        hull() {
            // Esquinas del rectángulo redondeado
            translate([redondeo_m920q, redondeo_m920q, 0])
                cylinder(h=fondo+profundidad_bandeja, r=redondeo_m920q);
            
            translate([ancho_m920q-redondeo_m920q, redondeo_m920q, 0])
                cylinder(h=fondo+profundidad_bandeja, r=redondeo_m920q);
            
            translate([redondeo_m920q, alto_m920q-redondeo_m920q, 0])
                cylinder(h=fondo+profundidad_bandeja, r=redondeo_m920q);
            
            translate([ancho_m920q-redondeo_m920q, alto_m920q-redondeo_m920q, 0])
                cylinder(h=fondo+profundidad_bandeja, r=redondeo_m920q);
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
            
            // Restar el hueco para Lenovo M920q
            hueco_m920q();
            
            // AGUJERO KEYSTONE - aquí es donde debe ir
            hueco_keystone();
        }
        
        difference() {
            // Añadir la bandeja de apoyo
            bandeja_apoyo();
            hueco_m920q();
        }
    }
}

// Llamada de prueba
frontal_externo();