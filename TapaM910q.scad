difference(){
    difference(){
        difference(){
            union(){
                union(){
                    difference(){
                        difference(){
                            cube([113,150,1]);
                            cube([5,5,1]);
                        }
                        translate([0,145,0])
                            cube([5,5,1]);
                    }
                    translate([5,5,0])
                        cylinder(r=5, h=1, $fn=100);
                }
                translate([5,145])
                    cylinder(r=5, h=1, $fn=100);
            }
            translate([10,7])
                cube([80,20,1]);
        }
        translate([23,64])
            cylinder(r=2, h=1, $fn=100);
    }
    translate([85,63])
        cylinder(r=2, h=1, $fn=100);
}