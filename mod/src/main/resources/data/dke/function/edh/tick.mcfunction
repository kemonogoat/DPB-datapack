# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v216: ademas mueve el magma (mg_tick), las columnas de fuego (fc_tick), el volcan (v_tick) y la espera de 1 s por jugador (dke.edhc); limpia solo cuando no queda nada / ejecutor: servidor (compat/phase_tick) / forzar: /function dke:force/furious_eye_dash
# Ultimate v212: solo se limpia si no hay dragon (antes exigia Prime y al forzarlo en Chaos Prison desaparecia al instante) / ejecutor: servidor (compat/phase_tick) / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: tick global: ojo, ruedas y fin del ataque; se limpia si no hay dragon en Prime / ejecutor: servidor (compat/phase_tick) / forzar: /function dke:force/eye_dash
execute if score $eha dke.edh matches 1.. run scoreboard players remove $eha dke.edh 1
# DPB mod 1.0.20: tambien lo lanza el cofre de ender de la raid: solo se limpia si no hay dragon ni cofre; ojo (eye) y rueda (eyewheel) dibujados por el mod, sin bloques; la rueda crece al cargar / ejecutor: servidor (compat/phase_tick) / forzar: /function dke:force/eye_dash
execute unless entity @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,limit=1] unless entity @e[type=minecraft:item_display,tag=dke.rchest,limit=1] run return run function dke:edh/clean
execute if score 10tick trueEnding_clock matches 1 run dpbvfx spin @e[type=minecraft:item_display,tag=dke.edh.e] eye 1.4 2ce0a8 14
execute as @e[type=minecraft:item_display,tag=dke.edh.e,tag=!dke.edh.ef] at @s run function dke:edh/e_tick
execute as @e[type=minecraft:marker,tag=dke.edh.w] at @s run function dke:edh/w_tick
# DPB mod 1.0: aro rodante del mod en cada rueda (radio segun nivel; morado, la furiosa naranja) con chispas donde toca el suelo, renovado cada 10 ticks / ejecutor: global / forzar: /function dke:force/eye_dash
execute if score 10tick trueEnding_clock matches 1 run dpbvfx spin @e[type=minecraft:marker,tag=dke.edh.w,tag=!dke.edh.f,scores={dke.edhl=1}] eyewheel 3.1 2eff9b 14
execute if score 10tick trueEnding_clock matches 1 run dpbvfx spin @e[type=minecraft:marker,tag=dke.edh.w,tag=!dke.edh.f,scores={dke.edhl=2}] eyewheel 2.33 2eff9b 14
execute if score 10tick trueEnding_clock matches 1 run dpbvfx spin @e[type=minecraft:marker,tag=dke.edh.w,tag=!dke.edh.f,scores={dke.edhl=3}] eyewheel 0.9 2eff9b 14
execute if score 10tick trueEnding_clock matches 1 run dpbvfx spin @e[type=minecraft:marker,tag=dke.edh.w,tag=dke.edh.f,scores={dke.edhl=1}] eyewheel 3.1 ff6a1a 14
execute if score 10tick trueEnding_clock matches 1 run dpbvfx spin @e[type=minecraft:marker,tag=dke.edh.w,tag=dke.edh.f,scores={dke.edhl=2}] eyewheel 2.33 ff6a1a 14
execute if score 10tick trueEnding_clock matches 1 run dpbvfx spin @e[type=minecraft:marker,tag=dke.edh.w,tag=dke.edh.f,scores={dke.edhl=3}] eyewheel 0.9 ff6a1a 14
scoreboard players add @a dke.edhc 0
scoreboard players remove @a[scores={dke.edhc=1..}] dke.edhc 1
execute as @e[type=minecraft:marker,tag=dke.edh.mg] at @s run function dke:edh/mg_tick
execute as @e[type=minecraft:marker,tag=dke.edh.fc] at @s run function dke:edh/fc_tick
execute unless entity @e[type=minecraft:item_display,tag=dke.edh.e,limit=1] unless entity @e[type=minecraft:marker,tag=dke.edh.w,limit=1] unless entity @e[type=minecraft:marker,tag=dke.edh.mg,limit=1] unless entity @e[type=minecraft:marker,tag=dke.edh.fc,limit=1] run function dke:edh/clean
