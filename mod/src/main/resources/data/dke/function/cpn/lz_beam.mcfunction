# DPB mod 1.0.53: laser nuevo del dragon (a23, lines dlaser, vfx.client.CpLasers): rojo grueso y animado con charcos de lava morada donde choca; dano como f1/lc_beam / ejecutor: marcador dke.cpnlr, en la boca y con el giro del laser / forzar: /dpb attack cp/a23
kill @e[type=minecraft:marker,tag=dke.f1le]
scoreboard players set temp trueEnding_count 0
function dke:cpn/lz_ray
scoreboard players reset temp trueEnding_count
execute if entity @e[type=minecraft:marker,tag=dke.f1lh,limit=1] run scoreboard players set $lcx dke.f1 0
execute unless entity @e[type=minecraft:marker,tag=dke.f1lh,limit=1] run scoreboard players add $lcx dke.f1 1
dpbvfx lines dlaser ~ ~ ~ 230 0 FF2030 3
kill @e[type=minecraft:marker,tag=dke.f1le]
