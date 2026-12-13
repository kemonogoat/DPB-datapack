# DPB mod 1.0.42: sin particulas vanilla (destello = dpbvfx orb burst del color de la reliquia); sube y tiene aura en Java (island.Relics) / ejecutor: marcador dke.rbm / forzar: execute at @p summon marker run function dke:raid/bs_relic {it:"minecraft:nether_star",c:16777215,s:4,k:"t"}
# Ultimate v172: macro it, c, s, k: murio el warden/wither de la raid: su fragmento de eco (glow cian) o su estrella (glow blanco) sale y sube levitando (island.Relics) / ejecutor: marcador dke.rbm (ultima posicion del jefe) / forzar: execute at @p summon marker run function dke:raid/bs_relic {it:"minecraft:nether_star",c:16777215,s:4,k:"t"}
$summon minecraft:item_display ~ ~1.8 ~ {Tags:["dke.rbr","dke.rbr$(k)","dke.rbrn"],item:{id:"$(it)",count:1},item_display:"fixed",billboard:"center",brightness:{block:15,sky:15},teleport_duration:2,view_range:4f,Glowing:1b,glow_color_override:$(c),transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[$(s)f,$(s)f,$(s)f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players set @e[type=minecraft:item_display,tag=dke.rbrn] dke.rpt 0
tag @e[type=minecraft:item_display,tag=dke.rbrn] remove dke.rbrn
execute if entity @s[tag=dke.rbmw] run dpbvfx orb relicb burst ~ ~1.8 ~ 29DFFF 1.6 16 1
execute if entity @s[tag=dke.rbmt] run dpbvfx orb relicb burst ~ ~1.8 ~ A040FF 1.6 16 1
playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 1.2 0.3
kill @s
