// Pieza de prueba para hueco keystone - Mínimo gasto de plástico
// Dimensiones de la pieza de prueba
test_ancho = 35;           // Ancho mínimo alrededor del hueco
test_alto = 35;            // Alto mínimo alrededor del hueco  
test_fondo = 5;            // Mismo grosor que el panel original

// PARÁMETROS PARA EL AGUJERO KEYSTONE (tus medidas actualizadas)
keystone_ancho = 15.7;     // 14.5 original
keystone_alto = 16.7;      // 16 original
keystone_extension = 3.7;  // Extensión superior para la pestaña
keystone_extension_ancho = 10.7;  // Ancho de la extensión de la pestaña
inserto_sujeccion = 5.5;

// Posición centrada en la pieza de prueba
keystone_x = (test_ancho - keystone_ancho) / 2;
keystone_y = (test_alto - keystone_alto - keystone_extension) / 2;

// Módulo: hueco keystone para prueba con rebaje trasero y biselado
module hueco_keystone_test() {
    union() {
        // Cuerpo principal del keystone
        translate([keystone_x, keystone_y, -0.1]) {
            cube([keystone_ancho, keystone_alto, test_fondo + 0.2]);
        }
        // Extensión superior para la pestaña
        translate([keystone_x + (keystone_ancho - keystone_extension_ancho)/2, 
                   keystone_y + keystone_alto, -0.1]) {
            cube([keystone_extension_ancho, keystone_extension, test_fondo + 0.2]);
        }
        // Rebaje trasero para que la pestaña pueda expandirse (aumentado)
        translate([keystone_x + (keystone_ancho - keystone_extension_ancho)/2 - 1, 
                   keystone_y + keystone_alto - 1, test_fondo - 3]) {
            cube([keystone_extension_ancho + 2, keystone_extension + 3, 3.1]);
        }
        
        // NUEVO: Biselado frontal para facilitar inserción (cuerpo principal)
        translate([keystone_x - 0.5, keystone_y - 0.5, -0.1]) {
            cube([keystone_ancho + 1, keystone_alto + 1, 1]);
        }
        // NUEVO: Biselado frontal para extensión de pestaña
        translate([keystone_x + (keystone_ancho - keystone_extension_ancho)/2 - 0.3, 
                   keystone_y + keystone_alto - 0.3, -0.1]) {
            cube([keystone_extension_ancho + 0.6, keystone_extension + 0.6, 1]);
        }
    }
}

// Pieza de prueba principal
module pieza_prueba_keystone() {
    difference() {
        // Bloque base pequeño
        cube([test_ancho, test_alto, test_fondo]);
        
        // Restar el hueco keystone
        hueco_keystone_test();
    }
}

// Renderizar la pieza de prueba
pieza_prueba_keystone();

// Información para impresión
echo("=== INFORMACIÓN DE IMPRESIÓN ===");
echo("Dimensiones de la pieza:", test_ancho, "x", test_alto, "x", test_fondo, "mm");
echo("Volumen aproximado:", test_ancho * test_alto * test_fondo / 1000, "cm³");
echo("Tiempo estimado impresión: ~5-10 minutos");
echo("Material estimado: ~1-2g de filamento");
echo("=== MEDIDAS DEL HUECO ===");
echo("Cuerpo principal:", keystone_ancho, "x", keystone_alto, "mm");
echo("Extensión pestaña:", keystone_extension_ancho, "x", keystone_extension, "mm");