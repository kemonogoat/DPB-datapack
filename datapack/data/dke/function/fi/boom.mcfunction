# v28: sin particulas de explosion repartidas (explosion / explosion_emitter): solo una explosion de creeper (explosion_emitter + sonido) en el centro; se mantienen las particulas que se alejan (end_rod, flame, flash).
# explosion: solo animacion/sonido (sin explosion real, no destruye objetos) + 100 de dano (magic) a quien siga en el cubo 20x20x20
playsound dke:ender_fission.explosion hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.9
playsound dke:ender_fission.explosion hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1
particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..160]
particle minecraft:flash ~ ~ ~ 5 5 5 0 10 force @a[distance=..160]
particle minecraft:end_rod ~ ~ ~ 0 0 0 1.2 150 force @a[distance=..160]
particle minecraft:dragon_breath ~ ~ ~ 0 0 0 0.8 35 force @a[distance=..160]
particle minecraft:witch ~ ~ ~ 0 0 0 0.8 25 force @a[distance=..160]
particle minecraft:end_rod ~ ~ ~ 0 0 0 0.8 25 force @a[distance=..160]
particle minecraft:squid_ink ~ ~ ~ 0 0 0 0.8 15 force @a[distance=..160]
# v343: la zona es un prisma HEXAGONAL (apotema 15, o 32 en la 3a de FURIOUS FISSION; vertices al N y S, lados planos al E y O; piso y techo planos). 100 de dano (magic) a quien este dentro
execute store result score $cx dke.fi run data get entity @s Pos[0] 100
execute store result score $cz dke.fi run data get entity @s Pos[2] 100
scoreboard players set $500 dke.fi 500
scoreboard players set $866 dke.fi 866
execute unless score $fbig dke.fi matches 1 run scoreboard players set $L dke.fi 1500000
execute unless score $fbig dke.fi matches 1 run scoreboard players set $nL dke.fi -1500000
execute unless score $fbig dke.fi matches 1 run scoreboard players set $Lx dke.fi 1500
execute unless score $fbig dke.fi matches 1 run scoreboard players set $nLx dke.fi -1500
execute if score $fbig dke.fi matches 1 run scoreboard players set $L dke.fi 3200000
execute if score $fbig dke.fi matches 1 run scoreboard players set $nL dke.fi -3200000
execute if score $fbig dke.fi matches 1 run scoreboard players set $Lx dke.fi 3200
execute if score $fbig dke.fi matches 1 run scoreboard players set $nLx dke.fi -3200
execute unless score $fbig dke.fi matches 1 positioned ~-15 ~-15 ~-18.5 as @a[dx=30,dy=30,dz=37,gamemode=!spectator] run function dke:fi/hex_hit
execute if score $fbig dke.fi matches 1 positioned ~-32 ~-32 ~-37.5 as @a[dx=64,dy=64,dz=75,gamemode=!spectator] run function dke:fi/hex_hit
# las golden spears desaparecen con la explosion; explosion vistosa extra
execute if score $fbig dke.fi matches 1 run kill @e[type=minecraft:marker,tag=dke.gsp.f]
execute if score $fbig dke.fi matches 1 run function dke:fi/boom_big
# Ultimate v121: destello final. Forzar: /function dke:force/ender_fission (o furious_fission)
function dke:fi/boom_fx
