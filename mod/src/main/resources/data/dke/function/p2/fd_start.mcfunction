# DPB mod 1.0.69: ATAQUE FURIOUS DIVE | Prime (fase 3), FURIOUS | id 24
# DPB mod 1.0.69: ATAQUE que hace: 3 rondas de 3 dives, rugido, dive central con explosion de creeper mutante y 8 beacons / ejecutor: dragon / forzar: /dpb attack furious_dive
# v321: FURIOUS DIVE. Ejecutor: dragon. 3 rondas de 3 dives simultaneos (t=1,50,100), rugido (t=150), dive central (t=165) -> explosion de creeper mutante cargado -> 8 beacons (4 N/S/E/O y 3 s despues 4 en diagonal). Controla p2/fd_tick.
kill @e[type=minecraft:ender_dragon,tag=dke.fd]
kill @e[type=mutantmonsters:mutant_creeper,tag=dke.fdcre]
scoreboard players set $fdb dke.sq 0
scoreboard players set $fd dke.sq 1
