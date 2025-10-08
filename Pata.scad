$fn = 70;  // Número de segmentos para redondeos suaves
diametro_tornillo = 6.4;

difference() {
    // Cilindro base de 22mm diámetro x 10mm altura
    cylinder(h=10, d=21, center=true);
    
    // Agujero para tornillo de 6.4mm diámetro x 5mm profundidad
    cylinder(h=11, d=diametro_tornillo, center=true);
    
    // Agujero central de 5mm diámetro que atraviesa completamente
    //cylinder(h=11, d=5, center=true);
    
    // Rebaje superior de 19mm diámetro x 2mm profundidad
    translate([0, 0, 4])
        //cylinder(h=4, d=12, center=true);
        cylinder(h=2, d=19.2, center=true);
    translate([0, 0, 4])
        //cylinder(h=4, d=12, center=true);
        cylinder(h=6, d=11.0, center=true);
}