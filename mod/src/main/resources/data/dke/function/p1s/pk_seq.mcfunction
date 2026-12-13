# DPB mod 1.0.17: liberacion de la Chaos Prison dibujada por el mod (fx prison: carga de las llaves, dos tajos en X y la jaula que revienta), sin particulas y con los mismos tiempos / ejecutor: servidor (pk_tick) / forzar: function dke:force/free_dragon
# DPB mod 1.0.43: un 15 % mas lenta (tiempos x1,15) y con rugido del dragon al romperse la jaula (t52) / ejecutor: servidor (pk_tick) / forzar: function dke:force/free_dragon
# Ultimate v195: secuencia del corte de las llaves ($pkt): 1-19 vuelan a su sitio con estela | 20 glow y carga | 20-34 chispas | 35-44 cortan en X hacia el dragon (pk/s1..s10, capturas/key slash.png) | 45 el cubo se rompe (cube_off) y las llaves desaparecen | 46-60 queda el corte | 61 fin / ejecutor: servidor (pk_tick, sigue durante la pausa pz) / forzar: function dke:force/free_dragon
scoreboard players add $pkt dke.p1s 1
# sonidos en master: la pausa pz corta hostile/neutral/ambient cada tick
execute if score $pkt dke.p1s matches 1 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run playsound minecraft:block.vault.activate master @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.7
execute if score $pkt dke.p1s matches 23 run data merge entity @e[type=minecraft:item_display,tag=dke.pk1,limit=1] {teleport_duration:1,Glowing:1b}
execute if score $pkt dke.p1s matches 23 run data merge entity @e[type=minecraft:item_display,tag=dke.pk2,limit=1] {teleport_duration:1,Glowing:1b}
execute if score $pkt dke.p1s matches 23 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run playsound minecraft:block.trial_spawner.about_to_spawn_item master @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6
execute if score $pkt dke.p1s matches 23 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run playsound minecraft:item.trident.return master @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.5
execute if score $pkt dke.p1s matches 40 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run playsound minecraft:entity.player.attack.sweep master @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.5
execute if score $pkt dke.p1s matches 40 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run playsound minecraft:item.trident.riptide_3 master @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.8
execute if score $pkt dke.p1s matches 46 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run playsound minecraft:entity.player.attack.sweep master @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.7
execute if score $pkt dke.p1s matches 40 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run function dke:p1s/pk/s1
execute if score $pkt dke.p1s matches 41 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run function dke:p1s/pk/s2
execute if score $pkt dke.p1s matches 43 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run function dke:p1s/pk/s3
execute if score $pkt dke.p1s matches 44 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run function dke:p1s/pk/s4
execute if score $pkt dke.p1s matches 45 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run function dke:p1s/pk/s5
execute if score $pkt dke.p1s matches 46 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run function dke:p1s/pk/s6
execute if score $pkt dke.p1s matches 47 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run function dke:p1s/pk/s7
execute if score $pkt dke.p1s matches 48 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run function dke:p1s/pk/s8
execute if score $pkt dke.p1s matches 49 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run function dke:p1s/pk/s9
execute if score $pkt dke.p1s matches 51 as @e[type=minecraft:marker,tag=dke.pkm,limit=1] at @s run function dke:p1s/pk/s10
execute if score $pkt dke.p1s matches 52 run function dke:p1s/pk_cut
execute if score $pkt dke.p1s matches 52 as @e[type=minecraft:ender_dragon,limit=1] at @s run playsound minecraft:entity.ender_dragon.growl master @a[predicate=dke:dragon_lair] ~ ~ ~ 10 0.6
execute if score $pkt dke.p1s matches 54 as @e[type=minecraft:ender_dragon,limit=1] at @s run playsound minecraft:entity.ender_dragon.growl master @a[predicate=dke:dragon_lair] ~ ~ ~ 10 0.8
execute if score $pkt dke.p1s matches 70.. run function dke:p1s/pk_kill
