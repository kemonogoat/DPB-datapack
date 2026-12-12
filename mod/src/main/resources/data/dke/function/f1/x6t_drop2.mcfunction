# Ultimate v96: suelta la flecha en el punto desplazado ($(dx), $(dz)). Ejecutor: marker del punto. Forzar: /function dke:force/cp/t29
$summon minecraft:arrow ~$(dx) ~18 ~$(dz) {Motion:[0.0,-3.0,0.0],damage:4.5d,pickup:0b,life:1140s,Glowing:1b,Tags:["dke.f1xarr"]}
# DPB mod 1.0.2g: contorno morado
team join dke_arw @e[type=minecraft:arrow,tag=dke.f1xarr,team=]
