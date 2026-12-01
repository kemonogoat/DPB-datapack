# Ultimate v169: ISLA JARDIN: largo (4..10) y madera (roble / roble oscuro) de la raiz / ejecutor: servidor, en el end stone de abajo de la isla / forzar: function dke:isl/roots
execute store result score #l dke.isl run random value 4..10
execute store result score #w dke.isl run random value 0..1
execute positioned ~ ~-1 ~ run function dke:isl/rt_seg
