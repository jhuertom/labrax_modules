// Parámetros generales
ancho = 254;
alto = 43;
fondo = 5;
redondeo = 1.5;
$fn = 50;

// Parámetros para rack de 10"
diametro_tornillo = 6.4;
distancia_borde = 10.5;
separacion_tornillos = 15.875;
longitud_agujero = 10;

// PARÁMETROS PARA BAHÍA DE DISCO DURO
ancho_bahia_frontal = 107; // Ancho del frontal (en contacto con panel)
ancho_bahia_interior = 110; // Ancho interior de la bahía
alto_bahia = 26;          // Alto de la bahía
profundidad_bahia = 50;   // Profundidad de la bahía
grosor_pared = 5;         // Grosor de las paredes laterales
redondeo_bahia = 2;       // Redondeo de esquinas

// PARÁMETROS PARA PESTAÑAS DE BLOQUEO DEL CADDY
pestana_ancho = 5;        // Profundidad del agujero (generoso)
pestana_alto = 4;        // Alto de la pestaña (generoso)
pestana_distancia_frontal = 7; // Distancia desde el frontal (~7cm)
pestana_distancia_borde = 0; // Distancia desde borde superior/inferior

// Calcular posición centrada de la bahía
posicion_bahia_x = (ancho - ancho_bahia_frontal) / 2;
posicion_bahia_y = (alto - alto_bahia) / 2;

// PARÁMETROS PARA EL AGUJERO KEYSTONE
keystone_ancho = 15.7;
keystone_alto = 16.7;
keystone_extension = 3.7;
keystone_extension_ancho = 10.7;
inserto_sujeccion = 5.5;

// Posición del agujero keystone
keystone_x = posicion_bahia_x + ancho_bahia_frontal + grosor_pared * 2;
keystone_y = alto/2 - keystone_alto/2;

// Módulo Keystone
module hueco_keystone() {
    planeZ = 2.5;
    translate([0,0,planeZ])
        mirror([0,0,1])
        translate([0,0,-planeZ]) {
        union() {
            translate([keystone_x, keystone_y, -0.1]) {
                cube([keystone_ancho, keystone_alto, fondo + 0.2]);
            }
            translate([keystone_x + (keystone_ancho - keystone_extension_ancho)/2, 
                       keystone_y + keystone_alto, -0.1]) {
                cube([keystone_extension_ancho, keystone_extension, fondo + 0.2]);
            }
            translate([keystone_x + (keystone_ancho - keystone_extension_ancho)/2 - 1, 
                       keystone_y + keystone_alto - 1, fondo - 3]) {
                cube([keystone_extension_ancho + 2, keystone_extension + 3, 3.1]);
            }
            translate([keystone_x - 0.5, keystone_y - 0.5, -0.1]) {
                cube([keystone_ancho + 1, keystone_alto + 1, 1]);
            }
            translate([keystone_x + (keystone_ancho - keystone_extension_ancho)/2 - 0.3, 
                       keystone_y + keystone_alto - 0.3, -0.1]) {
                cube([keystone_extension_ancho + 0.6, keystone_extension + 0.6, 1]);
            }
        }
    }
}

// Módulo: bahía para disco duro con expansión interior
module bahia_hdd() {
    // Parte frontal (107mm) - en el grosor del panel
    translate([posicion_bahia_x, posicion_bahia_y, -0.1]) {
        hull() {
            translate([redondeo_bahia, redondeo_bahia, 0])
                cylinder(h=fondo+0.2, r=redondeo_bahia);
            translate([ancho_bahia_frontal-redondeo_bahia, redondeo_bahia, 0])
                cylinder(h=fondo+0.2, r=redondeo_bahia);
            translate([redondeo_bahia, alto_bahia-redondeo_bahia, 0])
                cylinder(h=fondo+0.2, r=redondeo_bahia);
            translate([ancho_bahia_frontal-redondeo_bahia, alto_bahia-redondeo_bahia, 0])
                cylinder(h=fondo+0.2, r=redondeo_bahia);
        }
    }
    
    // Parte interior (110mm) - desde el fondo del panel hasta profundidad total
    diferencia_ancho = ancho_bahia_interior - ancho_bahia_frontal;
    translate([posicion_bahia_x - diferencia_ancho/2, posicion_bahia_y, fondo]) {
        hull() {
            translate([redondeo_bahia, redondeo_bahia, 0])
                cylinder(h=profundidad_bahia-fondo, r=redondeo_bahia);
            translate([ancho_bahia_interior-redondeo_bahia, redondeo_bahia, 0])
                cylinder(h=profundidad_bahia-fondo, r=redondeo_bahia);
            translate([redondeo_bahia, alto_bahia-redondeo_bahia, 0])
                cylinder(h=profundidad_bahia-fondo, r=redondeo_bahia);
            translate([ancho_bahia_interior-redondeo_bahia, alto_bahia-redondeo_bahia, 0])
                cylinder(h=profundidad_bahia-fondo, r=redondeo_bahia);
        }
    }
}

// Módulo: estructura de soporte para la bahía
module soporte_bahia() {
    diferencia_ancho = ancho_bahia_interior - ancho_bahia_frontal;
    pos_x_interior = posicion_bahia_x - diferencia_ancho/2;
    
    union() {
        // Pared inferior (base)
        translate([pos_x_interior - grosor_pared, posicion_bahia_y - grosor_pared, 0]) {
            cube([ancho_bahia_interior + grosor_pared*2, grosor_pared, profundidad_bahia]);
        }
        
        // Pared superior
        translate([pos_x_interior - grosor_pared, 
                   posicion_bahia_y + alto_bahia, 0]) {
            cube([ancho_bahia_interior + grosor_pared*2, grosor_pared, profundidad_bahia-35]);
        }
        
        // Pared lateral izquierda
        difference() {
            translate([pos_x_interior - grosor_pared, 
                       posicion_bahia_y - grosor_pared, 0]) {
                cube([grosor_pared, alto_bahia + grosor_pared*2, profundidad_bahia]);
            }
            // Bisel superior
            translate([pos_x_interior - grosor_pared,
                       posicion_bahia_y + alto_bahia + grosor_pared*2,
                       15])
                rotate([45,0,0])
                    cube([grosor_pared, alto_bahia + grosor_pared*2, profundidad_bahia*1.5]);
            // Agujeros para insertos
            translate([pos_x_interior - grosor_pared, posicion_bahia_y + 8, 15]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_pared, d=inserto_sujeccion);
            }
            translate([pos_x_interior - grosor_pared, posicion_bahia_y + alto_bahia - 8, 15]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_pared, d=inserto_sujeccion);
            }
            translate([pos_x_interior - grosor_pared, posicion_bahia_y + 8, 30]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_pared, d=inserto_sujeccion);
            }
                        // AGUJERO PARA PESTAÑA SUPERIOR (en la pared lateral izquierda)
            translate([pos_x_interior - grosor_pared - 0.1, 
                       posicion_bahia_y + pestana_distancia_borde, 
                       pestana_distancia_frontal]) {
                cube([grosor_pared + 0.2, pestana_alto, pestana_ancho]);
            }
            
            // AGUJERO PARA PESTAÑA INFERIOR (en la pared lateral izquierda)
            translate([pos_x_interior - grosor_pared - 0.1, 
                       posicion_bahia_y + alto_bahia - pestana_distancia_borde - pestana_alto, 
                       pestana_distancia_frontal]) {
                cube([grosor_pared + 0.2, pestana_alto, pestana_ancho]);
            }
        }
        
        // Pared lateral derecha CON AGUJEROS PARA PESTAÑAS
        difference() {
            translate([pos_x_interior + ancho_bahia_interior, 
                       posicion_bahia_y - grosor_pared, 0]) {
                cube([grosor_pared, alto_bahia + grosor_pared*2, profundidad_bahia]);
            }
            // Bisel superior
            translate([pos_x_interior + ancho_bahia_interior,
                       posicion_bahia_y + alto_bahia + grosor_pared*2,
                       15])
                rotate([45,0,0])
                    cube([grosor_pared, alto_bahia + grosor_pared*2, profundidad_bahia*1.5]);
            // Agujeros para insertos
            translate([pos_x_interior + ancho_bahia_interior, posicion_bahia_y + 8, 15]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_pared, d=inserto_sujeccion);
            }
            translate([pos_x_interior + ancho_bahia_interior, posicion_bahia_y + alto_bahia - 8, 15]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_pared, d=inserto_sujeccion);
            }
            translate([pos_x_interior + ancho_bahia_interior, posicion_bahia_y + 8, 30]) {
                rotate([0, 90, 0])
                    cylinder(h=grosor_pared, d=inserto_sujeccion);
            }
        }
    }
}

// Módulo: agujero alargado individual
module agujero_alargado(x, y) {
    translate([x, y, -0.1]) {
        hull() {
            translate([-longitud_agujero/2, 0, 0])
                cylinder(h=fondo+0.2, d=diametro_tornillo);
            translate([longitud_agujero/2, 0, 0])
                cylinder(h=fondo+0.2, d=diametro_tornillo);
        }
    }
}

// Módulo: huecos para tornillos de rack
module huecos_rack() {
    // Lado izquierdo
    agujero_alargado(distancia_borde, alto/2 - separacion_tornillos);
    agujero_alargado(distancia_borde, alto/2);
    agujero_alargado(distancia_borde, alto/2 + separacion_tornillos);
    
    // Lado derecho
    agujero_alargado(ancho-distancia_borde, alto/2 - separacion_tornillos);
    agujero_alargado(ancho-distancia_borde, alto/2);
    agujero_alargado(ancho-distancia_borde, alto/2 + separacion_tornillos);
}

// Módulo principal: panel frontal con bahía HDD
module frontal_externo() {
    union() {
        difference() {
            // Panel frontal base con esquinas redondeadas
            hull() {
                translate([redondeo, redondeo, 0])
                    cylinder(h=fondo, r=redondeo);
                translate([ancho-redondeo, redondeo, 0])
                    cylinder(h=fondo, r=redondeo);
                translate([redondeo, alto-redondeo, 0])
                    cylinder(h=fondo, r=redondeo);
                translate([ancho-redondeo, alto-redondeo, 0])
                    cylinder(h=fondo, r=redondeo);
            }
            
            // Restar agujeros para tornillos de rack
            huecos_rack();
            
            // Restar bahía
            bahia_hdd();
            
            // Agujero keystone (opcional, comentado por defecto)
            // translate([20, 0, 0]) {
            //     hueco_keystone();
            // }
        }
        
        // Añadir soporte para la bahía
        difference() {
            soporte_bahia();
            // Restar la bahía del soporte
            bahia_hdd();
        }
    }
}

// Generar el panel
frontal_externo();