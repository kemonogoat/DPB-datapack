# Ultimate v160: crea el ojo de ender del centro (sobre el pilar): display dke.p1star, shulker invisible dke.p1eh (flechas, advancement dke:p1s_eye_hit) e interaccion dke.p1ei (cuerpo a cuerpo) / ejecutor: servidor / forzar: function dke:p1s/eye_spawn
kill @e[type=minecraft:item_display,tag=dke.p1star]
kill @e[type=minecraft:shulker,tag=dke.p1eh]
kill @e[type=minecraft:interaction,tag=dke.p1ei]
kill @e[type=minecraft:text_display,tag=dke.p1et]
execute in minecraft:the_end positioned 0 0 0 if loaded 0 64 0 positioned over motion_blocking_no_leaves run function dke:p1s/eye_at
