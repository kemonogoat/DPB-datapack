# Ultimate v119: efectos de SNIPER TOWER: circulo de invocacion en la torre (primeros 40 ticks), mira hacia el objetivo cada 3 ticks y contador de disparos restantes. Ejecutor: blaze/breeze (dke.st). Forzar: /function dke:force/sniper_tower
execute if score @s dke.crv matches 0 run data modify storage dke:stw fx set value {c:"[1.0,0.45,0.1]",p:"flame"}
execute if score @s dke.crv matches 1 run data modify storage dke:stw fx set value {c:"[0.5,0.85,1.0]",p:"snowflake"}
execute if score $stt dke.stw matches ..40 run function dke:stw/summon_fx with storage dke:stw fx
scoreboard players set $mx dke.stw 10
execute if score @s dke.crv matches 1 run scoreboard players set $mx dke.stw 12
scoreboard players operation $mx dke.stw -= @s dke.crn
execute if score $mx dke.stw matches ..-1 run scoreboard players set $mx dke.stw 0
execute store result storage dke:stw fx.k int 1 run scoreboard players get $mx dke.stw
function dke:stw/cnt with storage dke:stw fx
scoreboard players operation $sq dke.stw = $stt dke.stw
scoreboard players set $3 dke.stw 3
scoreboard players operation $sq dke.stw %= $3 dke.stw
scoreboard players operation $sp dke.stw = @s dke.crp
execute if score $sq dke.stw matches 0 as @a[gamemode=!spectator,predicate=dke:dragon_lair] if score @s dke.pid = $sp dke.stw run tag @s add dke.stw.tg
execute if score $sq dke.stw matches 0 if entity @a[tag=dke.stw.tg,limit=1] positioned ~ ~1.2 ~ facing entity @a[tag=dke.stw.tg,limit=1] eyes positioned ^ ^ ^1.5 run function dke:vfx/sight with storage dke:stw fx
tag @a remove dke.stw.tg
