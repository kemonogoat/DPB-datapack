# v13: ya NO se usa bloque invisible (bloqueaba los ataques). Solo limpia barriers de versiones anteriores en la columna (0,0).
# La altura +12 ahora la da phase_pin (fase 1 y 4: posicion fija) y perch_lift (fases 2-3: sube al posarse).
execute in minecraft:the_end if loaded 0 64 0 run fill 0 -64 0 0 319 0 air replace barrier
