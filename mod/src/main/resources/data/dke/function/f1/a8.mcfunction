# DPB mod 1.0.69: ATAQUE THUNDER MARK | Chaos Prison (fase 1) | id a8
# DPB mod 1.0.69: ATAQUE que hace: 4 marcas de rayo sobre cada jugador, cada 1 s / ejecutor: dragon / forzar: /dpb attack cp/a8
execute if score $t dke.f1 matches 1 as @a[gamemode=!spectator,predicate=dke:dragon_lair] at @s run function dke:f1/bolt_mark
execute if score $t dke.f1 matches 21 as @a[gamemode=!spectator,predicate=dke:dragon_lair] at @s run function dke:f1/bolt_mark
execute if score $t dke.f1 matches 41 as @a[gamemode=!spectator,predicate=dke:dragon_lair] at @s run function dke:f1/bolt_mark
execute if score $t dke.f1 matches 61 as @a[gamemode=!spectator,predicate=dke:dragon_lair] at @s run function dke:f1/bolt_mark_last
execute if score $t dke.f1 matches 84.. run function dke:f1/atk_end
