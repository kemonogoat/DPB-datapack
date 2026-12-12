# Ultimate v172: macro it, c, s, k: murio el warden/wither de la raid: su fragmento de eco (glow cian) o su estrella (glow blanco) sale y sube levitando (bs_rtick) / ejecutor: marcador dke.rbm (ultima posicion del jefe) / forzar: execute at @p summon marker run function dke:raid/bs_relic {it:"minecraft:nether_star",c:16777215,s:4,k:"t"}
$summon minecraft:item_display ~ ~1.8 ~ {Tags:["dke.rbr","dke.rbr$(k)","dke.rbrn"],item:{id:"$(it)",count:1},item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:2,view_range:4f,Glowing:1b,glow_color_override:$(c),transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[$(s)f,$(s)f,$(s)f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players set @e[type=minecraft:item_display,tag=dke.rbrn] dke.rpt 0
tag @e[type=minecraft:item_display,tag=dke.rbrn] remove dke.rbrn
particle minecraft:flash ~ ~1.8 ~ 0 0 0 0 1 force @a[distance=..200]
particle minecraft:end_rod ~ ~1.8 ~ 0.3 0.3 0.3 0.15 30 force @a[distance=..200]
playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.2 0.3
kill @s
