# Ultimate v176: ISLA JARDIN: anade 20 intentos de cerezo en una isla ya hecha (radio 78..122, sobre pasto); carga los chunks y planta 2 s despues (ch_go) / ejecutor: servidor / forzar: function dke:isl/cherry
execute in minecraft:the_end run forceload add -144 -144 -1 143
execute in minecraft:the_end run forceload add 0 -144 143 143
schedule function dke:isl/ch_go 40t replace
