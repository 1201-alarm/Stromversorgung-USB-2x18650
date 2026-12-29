// 2S-USB-Akkubox  |  parametrischer Entwurf V0.2 – Klemmdeckel
// Einheit: mm | F6 rendern und STL exportieren.
// Jeweils "part" im Customizer waehlen.
// Die Anschlussplatte ist ein leicht austauschbares Teil.
// KEIN elektrisch oder thermisch geprueftes Produkt.
/* [Teil fuer Export] */
part = "assembly"; // [assembly,base,battery_lid,electronics_lid,tray,usb_panel,usb_panel_wide,blank_panel,coupon_base,coupon_lid]
/* [Gehäuse] */
L = 130;
W = 114;
base_h = 33;
wall = 2.8;
floor_h = 3;
lid_h = 3;
corner_r = 4;
seam_y = 53;
/* [Akkuhalter] */
// KUOQIY K029QY01, Produktbild 92 x 42 x 22
battery_l = 92;
battery_w = 42;
battery_h = 22;
battery_x = 15;
battery_y = 5.5;
battery_clear = 0.7;
/* [BMS] */
bms_l = 47.5;
bms_w = 24;
bms_h = 3.6;
bms_x = 15.5;
bms_y = 71;
/* [Konverter: vor Serien-Druck messen] */
// Eclipzion HJ-412, ASIN B0HPP18GVZ; Hersteller-Maßbild.
usb_pcb_l = 49.8;
usb_pcb_w = 35.9;
usb_pcb_h = 12;
usb_center_y = 84;
usb_face_x = L-4.1; // Buchsen vor der Stirnplatte, leicht versenkt
/* [USB-Stirnplatte] */
face_w = 44;
face_bottom = 5.5;
face_t = 2.3;
face_fit = 0.25;
face_lip = 1.5;
usb_open_w = 15.8;
usb_port_pitch = 17.1;
usb_wide_open_w = 36;
usb_open_h = 9.2;
usb_open_z = 13.2; // Unterkante der Öffnung in montierter Position
/* [Befestigung] */
boss_pilot = 2.5; // nur fuer die innere Platinenmontage
/* [Klemmdeckel und Schnappzungen] */
snap_w = 12;
snap_t = 1.5;
snap_clear = 0.35; // Luftspalt Zunge/Wand
snap_bite = 0.55; // Hinterschneidung an der Rastnase
snap_recess_depth = 0.85;
snap_side_clear = 0.55; // Spiel je Seite der 12 mm breiten Zunge
snap_len = 11.6;
grip_projection = 4.2;
grip_w = 26;

tray_t = 3;
tray_z = 6.5; // Oberkante der Sockel; Trägeroberseite z=9.5
usb_pcb_z = tray_z + tray_t + 3;
tray_x = 12.5;
tray_y = 63;
tray_l = L-20.5;
tray_w = 42;
tray_hole_d = 3.3;
$fn = 48;
eps=0.05;

assert(seam_y > battery_y + battery_w + battery_clear + 2.5, "Akkufach zu schmal.");
assert(usb_open_w + usb_port_pitch < face_w-5 && usb_wide_open_w < face_w-5, "USB-Oeffnung zu breit fuer das Wechselpanel.");
assert(usb_port_pitch > usb_open_w+0.9, "Steg zwischen USB-Buchsen zu schmal.");
assert(usb_open_z >= face_bottom+2 && usb_open_z+usb_open_h <= base_h-2, "USB-Fenster ausserhalb des Panels.");
assert(battery_h+floor_h < base_h-2, "Akkufach zu niedrig.");
assert(snap_bite > 0 && snap_bite < snap_recess_depth-0.1, "Rastnase oder Tasche unpassend.");
assert(snap_clear >= 0.15 && snap_t>=1.2 && snap_t<=1.8,"Federzunge: Drucktoleranz/Dicke pruefen.");
assert(snap_len>11.1 && snap_len<base_h-floor_h-1,"Federlaenge ausserhalb des Bereichs.");
assert(wall-snap_recess_depth>=1.8,"Restwand unzureichend.");


module rounded2d(l,w,r) {
  hull() for(x=[r,l-r], y=[r,w-r]) translate([x,y]) circle(r=r);
}
module outer_solid(h) {linear_extrude(h) rounded2d(L,W,corner_r);}
module blind_boss(x,y,z0,z1,d,pilot,depth) {
  translate([x,y,z0]) difference() {
    cylinder(d=d,h=z1-z0);
    translate([0,0,z1-z0-depth]) cylinder(d=pilot,h=depth+eps);
  }
}
// Je zwei Federzungen pro Laengsseite; versetzte Taschen in der Trennwand.
function batt_snaps() = [[30,wall,1],[85,wall,1],[30,seam_y-wall/2,-1],[85,seam_y-wall/2,-1]];
function elec_snaps() = [[52,seam_y+wall/2,1],[101,seam_y+wall/2,1],[52,W-wall,-1],[101,W-wall,-1]];
function tray_posts() = [[tray_x+5,tray_y+4.5],[tray_x+5,tray_y+tray_w-4.5],[tray_x+tray_l-12,tray_y+4.5],[tray_x+tray_l-12,tray_y+tray_w-4.5]];

// Profil in (u=nach innen, d=Tiefe unter Deckelunterseite).
// Extrusion in X: saubere, breite Federzungen statt punktfoermiger Nocken.
module x_prism(profile, width) {
 multmatrix([[0,0,1,0],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
  linear_extrude(height=width,center=true) polygon(profile);
}
module orient_snap(p,z0) {
 multmatrix([[1,0,0,p[0]],[0,p[2],0,p[1]],[0,0,-1,z0],[0,0,0,1]]) children();
}
// Rastnase: Einfuehrschraege unten, Ausrastschraege oben,
// dickere Wurzel, keine starre Sperre. Nur im elastischen Bereich nutzen.
module snap_tongue(p,z0=0) {
 orient_snap(p,z0) x_prism([
  [snap_clear,-0.25],
  [snap_clear,7.4],
  [-snap_bite,8.6],
  [-snap_bite,9.3],
  [snap_clear,11.0],
  [snap_clear,snap_len],
  [snap_clear+snap_t,snap_len],
  [snap_clear+snap_t,2.4],
  [snap_clear+snap_t+0.45,0.2],
  [snap_clear+snap_t+0.45,-0.25]
 ],snap_w);
}
// Tasche mit etwa 45-Grad Uebergaengen: keine Oeffnung zur Aussenseite.
module snap_pocket(p,z0=base_h) {
 orient_snap(p,z0) x_prism([
  [0.12,7.05],
  [-snap_recess_depth,7.95],
  [-snap_recess_depth,10.7],
  [0.12,11.65]
 ],snap_w+2*snap_side_clear);
}
module grip(cx,y,sign) {
 // Ueberstehende Grifflasche, in der Ebene des Deckels.
 translate([cx,y,0]) linear_extrude(lid_h)
  hull() for(dx=[-grip_w/2+3,grip_w/2-3])
   translate([dx,sign*(grip_projection-3)]) circle(r=3);
}
module body_shell() {
 difference() {
   union(){
     difference(){
       outer_solid(base_h);
       translate([wall,wall,floor_h]) linear_extrude(base_h-floor_h+eps)
         rounded2d(L-2*wall,W-2*wall,max(1,corner_r-wall));
     }
     // Verstärkte Stirnwand für senkrecht eingeschobene Wechselplatte.
     translate([L-5.7,seam_y+wall/2,floor_h-eps])
       cube([5.7, W-seam_y-wall/2-wall,base_h-floor_h+eps]);
     // Trennwand: Akkus und Elektronik.
     translate([wall-eps,seam_y-wall/2,floor_h-eps])
       cube([L-2*wall+2*eps,wall,base_h-floor_h+eps]);
   }
   // Abgedeckter Leitungsdurchlass in der Trennwand.
   translate([L-20,seam_y-wall/2-eps,18])
     cube([12,wall+2*eps,base_h-18+eps]);
   // Hauptfenster des Gehäuses in der verstärkten Stirnwand.
   translate([L-5.8,usb_center_y-(face_w-6)/2,face_bottom])
     cube([6,face_w-6,base_h-face_bottom+eps]);
   // Seitlich geführte Nut; das Panel kann von oben eingeschoben werden.
   translate([L-face_lip-face_t-2*face_fit,usb_center_y-face_w/2,face_bottom])
     cube([face_t+2*face_fit,face_w,base_h-face_bottom+eps]);
   // Kleine Kabelausführung oben am linken Elektronik-Ende (optional).
   // Kein Netzanschluss; bei Nutzung mit Kanten-/Zugentlastung versehen.
   translate([-eps,80,base_h-7]) cube([wall+2*eps,8,7+eps]);
   // Verdeckt liegende Schnapptaschen, getrennt fuer beide Deckel.
   for(p=concat(batt_snaps(),elec_snaps())) snap_pocket(p);
 }
}

module battery_locator(){
  // FDM-Toleranz, keine Klemmung der Batteriebox und keine Metallkontakte.
  x0=battery_x-battery_clear; x1=battery_x+battery_l+battery_clear;
  y0=battery_y-battery_clear; y1=battery_y+battery_w+battery_clear;
  // Segmentierte seitliche Anschlaege lassen Zugang zum Halter.
  for (x=[x0+7,x1-27]) {
   translate([x,y0-1.6,floor_h-eps]) cube([20,1.6,3+eps]);
   translate([x,y1,floor_h-eps]) cube([20,1.6,3+eps]);
  }
  // Drei kurze Endanschlaege, Kabelausgang in der Mitte frei.
  translate([x0-1.6,y0+7,floor_h-eps]) cube([1.6,27,3+eps]);
  for(y=[y0+1,y1-9])
   translate([x1,y,floor_h-eps]) cube([1.6,8,3+eps]);
}

module base(){
 union(){
   body_shell();
   battery_locator();
   // Keine Schraubendome fuer Deckel in V0.2; nur innere Traegersockel.
   for(p=tray_posts())
     blind_boss(p[0],p[1],floor_h-eps,tray_z,7.5,boss_pilot,tray_z-floor_h+0.0);
 }
}

module lid_shape(lo,hi) {
 intersection() {
   outer_solid(lid_h);
   translate([-eps,lo,0]) cube([L+2*eps,hi-lo,lid_h]);
 }
}
module battery_lid() {
 union(){
   lid_shape(0,seam_y-0.18);
   grip(L/2,0,-1);
   for(p=batt_snaps()) snap_tongue(p);
 }
}
module electronics_lid(){
 union(){
   difference() {
     lid_shape(seam_y+0.18,W);
     // Luftschlitze nur ueber der Elektronik.
     for (x=[42:7:98], y=[69,88])
       translate([x,y,-eps]) cube([2.4,13,lid_h+2*eps]);
   }
   grip(L/2,W,1);
   for(p=elec_snaps()) snap_tongue(p);
 }
}
// Teststueck: zwei identische Rastelemente in realer Wandstaerke.
coupon_l=34;
coupon_w=26;
coupon_h=17;
function coupon_snaps()=[[coupon_l/2,wall,1],[coupon_l/2,coupon_w-wall,-1]];
module coupon_base(){
 difference(){
  cube([coupon_l,coupon_w,coupon_h]);
  translate([wall,wall,floor_h]) cube([coupon_l-2*wall,coupon_w-2*wall,coupon_h-floor_h+eps]);
  for(p=coupon_snaps()) snap_pocket(p,coupon_h);
 }
}
module coupon_lid(){
 union(){
  cube([coupon_l,coupon_w,lid_h]);
  grip(coupon_l/2,0,-1);
  grip(coupon_l/2,coupon_w,1);
  for(p=coupon_snaps()) snap_tongue(p);
 }
}
module slot_x(cx,cy,l,d,z0,height){
 translate([0,0,z0]) hull()
   for(x=[cx-l/2+d/2,cx+l/2-d/2]) translate([x,cy,0]) cylinder(d=d,h=height);
}
module tray(){
 difference(){
  translate([tray_x,tray_y,0]) cube([tray_l,tray_w,tray_t]);
  // Senkbohrungen: Trägerbefestigung mit M3-Senkkopfschrauben.
  for(p=tray_posts()){
   translate([p[0],p[1],-eps]) cylinder(d=tray_hole_d,h=tray_t+2*eps);
   translate([p[0],p[1],tray_t-1.6]) cylinder(d1=tray_hole_d,d2=6.5,h=1.6+eps);
  }
  // Die Kontur der V0.1-Freischnitte bleibt fuer vorhandene Träger kompatibel.
  for(p=[[7.5,seam_y+7.5],[L-10.5,seam_y+7.5],[7.5,W-6.5],[L-10.5,W-6.5]])
   translate([p[0],p[1],-eps]) cylinder(d=11.6,h=tray_t+2*eps);
  // Kabelbinder-/Textilband-Schlitze für isoliert montiertes BMS.
  for(x=[28,49],y=[67.8,100.2])
   translate([x-4.2,y-1.3,-eps]) cube([8.4,2.6,tray_t+2*eps]);
  // Drei Langlöcher, Position aus dem frontalen Maßbild abgeleitet.
  // Lochabstände und -durchmesser am gelieferten HJ-412 prüfen.
  // Kleine Toleranz in x/y, für M2.5 mit Unterlegscheiben.
  for(p=[[usb_face_x-13.2,usb_center_y+0.2],
         [usb_face_x-30.0,usb_center_y-11.0],
         [usb_face_x-30.0,usb_center_y+11.6]])
   slot_x(p[0],p[1],8.0,4.0,-eps,tray_t+2*eps);
 }
}
module panel(mode="double"){
 p_w=face_w-2*face_fit;
 p_h=base_h-face_bottom-face_fit;
 // Flach auf Druckbett (X/Y = Breite/Höhe der montierten Stirnplatte).
 difference(){
   cube([p_w,p_h,face_t]);
   if(mode=="double")
    for(dy=[-usb_port_pitch/2,usb_port_pitch/2])
     translate([p_w/2+dy-usb_open_w/2,usb_open_z-face_bottom,-eps])
       cube([usb_open_w,usb_open_h,face_t+2*eps]);
   if(mode=="wide")
    translate([(p_w-usb_wide_open_w)/2,usb_open_z-face_bottom,-eps])
       cube([usb_wide_open_w,usb_open_h,face_t+2*eps]);
 }
}
module installed_panel(mode="double"){
 // lokale x -> Y; lokale y -> Z; lokale z -> X
 translate([L-face_lip-face_t-face_fit,usb_center_y-face_w/2+face_fit,face_bottom])
   multmatrix([[0,0,1,0],[1,0,0,0],[0,1,0,0],[0,0,0,1]]) panel(mode);
}
module assembly(){
 color("#39505d") base();
 color("#637e90") translate([0,0,tray_z]) tray();
 color("#9babb4") installed_panel();
 // Ersatzkörper: nur zur Kontrolle der Größenanordnung, nicht exportieren.
 color("#24272b") translate([battery_x,battery_y,floor_h]) cube([battery_l,battery_w,battery_h]);
 color("#28598b") translate([bms_x,bms_y,tray_z+tray_t+3]) cube([bms_l,bms_w,bms_h]);
 color("#c74642") translate([usb_face_x-usb_pcb_l,usb_center_y-usb_pcb_w/2,usb_pcb_z]) cube([usb_pcb_l,usb_pcb_w,1.6]);
 color("#c3c6c7") for(y=[usb_center_y-usb_port_pitch/2,usb_center_y+usb_port_pitch/2])
   translate([usb_face_x-14,y-7,usb_pcb_z+1.6]) cube([14,14,7]);
 color("#2e3439") translate([usb_face_x-usb_pcb_l+3,usb_center_y-15,usb_pcb_z+1.6])
   cube([12,30,usb_pcb_h-1.6]);
 // Deckel seitlich gelegt, um die Innenaufteilung zu zeigen.
 color("#526e80") translate([0,-11-grip_projection,lid_h]) rotate([180,0,0]) battery_lid();
 color("#526e80") translate([0,2*W+11+grip_projection,lid_h]) rotate([180,0,0]) electronics_lid();
}

if(part=="base") base();
// Deckel mit der grossen Aussenseite aufs Druckbett und den Zungen nach oben.
else if(part=="battery_lid") translate([0,seam_y-0.18,lid_h]) rotate([180,0,0]) battery_lid();
else if(part=="electronics_lid") translate([0,W+grip_projection,lid_h]) rotate([180,0,0]) electronics_lid();
else if(part=="coupon_base") coupon_base();
else if(part=="coupon_lid") translate([0,coupon_w+grip_projection,lid_h]) rotate([180,0,0]) coupon_lid();
else if(part=="tray") translate([-tray_x,-tray_y,0]) tray();
else if(part=="usb_panel") panel("double");
else if(part=="usb_panel_wide") panel("wide");
else if(part=="blank_panel") panel("blank");
else assembly();
