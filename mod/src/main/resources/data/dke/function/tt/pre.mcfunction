# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
# Ultimate v119: elige la torre del proximo disparo 12 ticks antes para cargarla (tt/pre_fx). Ejecutor: global. Forzar: /function dke:force/towertrident
execute store result score $pi dke.tt run random value 0..9
scoreboard players set $pp dke.tt 1
