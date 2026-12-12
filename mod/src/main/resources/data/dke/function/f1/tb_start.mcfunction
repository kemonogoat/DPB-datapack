# Ultimate v99: mejora visual/sonora de Chaos Prison (efectos dke:fx/cp/*, particulas forzadas solo a <=96 bloques, estelas dke.fxt). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# ejecutor: cristal de la torre. Arco a 5 bloques (horizontal, hacia el centro 0,0) y a 1,5 de altura sobre el cristal. Item display plano (el sprite del item mide 1 pixel de grosor), siempre de cara al jugador, con Poder 5 y Empuje 2
function dke:fx/cp/arrows
kill @e[type=minecraft:item_display,tag=dke.f1tb]
tag @a remove dke.f1xt
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.f1xt
execute facing 0.0 ~ 0.0 positioned ^ ^ ^5 positioned ~ ~1.5 ~ run summon minecraft:item_display ~ ~ ~ {Tags:["dke.f1tb"],billboard:"center",item_display:"fixed",brightness:{block:15,sky:15},view_range:0.0f,item:{id:"minecraft:bow",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:power":5,"minecraft:punch":2}}}},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[4f,4f,4f],right_rotation:[0f,0f,0f,1f]}}
playsound minecraft:item.crossbow.loading_start hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.0 1.0
