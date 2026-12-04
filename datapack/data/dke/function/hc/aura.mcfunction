# Ultimate v122: aura del mutante y barra de carga ($hct/1200) mientras carga. Ejecutor: mutante (dke.hce). Forzar: /function dke:force/furious_hypercharge
particle minecraft:dust{color:[0.6,0.1,0.9],scale:2.0} ~ ~1.5 ~ 0.8 1.5 0.8 0 4 force @a[distance=..160]
particle minecraft:reverse_portal ~ ~1.5 ~ 0.8 1.5 0.8 0.05 4 force @a[distance=..160]
execute if score $hcm dke.hc matches 0 run function dke:vfx/ar_2 {c:"[0.85,0.2,1.0]",s:1.5}
execute if score $hcm dke.hc matches 10 run function dke:vfx/ar_2 {c:"[0.85,0.2,1.0]",s:1.5}
scoreboard players operation $hk dke.hc = $hct dke.hc
scoreboard players set $120 dke.hc 120
scoreboard players operation $hk dke.hc /= $120 dke.hc
execute if score $hk dke.hc matches 11.. run scoreboard players set $hk dke.hc 10
execute store result storage dke:hc fx.k int 1 run scoreboard players get $hk dke.hc
execute positioned ~ ~4.6 ~ run function dke:hc/bar with storage dke:hc fx
