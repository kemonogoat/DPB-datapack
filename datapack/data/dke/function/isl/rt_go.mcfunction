# Ultimate v170: ISLA JARDIN: largo (10..22), parte gruesa (5..8 primeros bloques) y madera (roble / roble oscuro) de la raiz / ejecutor: servidor, en el end stone de abajo de la isla / forzar: function dke:isl/roots
execute store result score #l dke.isl run random value 10..22
execute store result score #k dke.isl run random value 5..8
execute store result score #w dke.isl run random value 0..1
execute positioned ~ ~-1 ~ run function dke:isl/rt_seg
