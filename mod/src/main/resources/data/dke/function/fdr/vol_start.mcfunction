# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# Ultimate v200: crea el volcan de FURIOUS DRILL (marcador dke.fdr.v, dura 20 s) / ejecutor: marcador dke.sd.g (sd/stop) / forzar: /function dke:force/furious_drill
summon minecraft:marker ~ ~ ~ {Tags:["dke.fdr.v"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.fdr.v,distance=..0.1] dke.sdi 0
playsound dke:fx.earthquake hostile @a[distance=..96] ~ ~ ~ 1 0.8
playsound minecraft:entity.ender_dragon.growl hostile @a[distance=..96] ~ ~ ~ 2 0.5
