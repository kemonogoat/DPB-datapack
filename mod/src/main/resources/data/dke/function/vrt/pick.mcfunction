# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# v94: VIRTUE-H DESACTIVADO (sin borrar): por defecto solo sale VIRTUE-V. Para reactivar H: /scoreboard players set $vh dke.vrt 1 (entonces H o V al azar). Ejecutor: dragon.
execute unless score $vh dke.vrt matches 1 run return run function dke:vrt/start_v
execute store result score $vr dke.vrt run random value 0..1
execute if score $vr dke.vrt matches 0 run function dke:vrt/start
execute if score $vr dke.vrt matches 1 run function dke:vrt/start_v
