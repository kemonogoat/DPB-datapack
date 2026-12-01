Dragon Prime Battle - Ultimate v178 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v178]
- Invocacion de cristales: la espiral del centro es una GALAXIA de dust de colores (nucleo blanco-amarillo, rosa, morado, azul y cian en el borde) con polvo de estrellas disperso (sm/arm_p, spiral, on, end).

[Ultimate v177]
- Animacion de invocacion de los cristales (mod BEI DPB 3.1.2-dpb8 llama a dke:sm/next, sm/on, sm/end en cada pilar):
  - el centro dispara una perla de ender con estela de end rod hacia cada cristal que va a aparecer (sm/pearl, p_tick, p_hit);
  - la ultima torre activa traza una linea de particulas hasta la siguiente (sm/line, ln);
  - espiral en el centro con un brazo por torre activa, solo durante la animacion (sm/spiral, arm).
  Probar: invocar al dragon con los 4 cristales del portal (o /end_island reset y volver a invocar).

[Ultimate v176]
- ISLA JARDIN: cerezos (un tercio de los arboles, isl/tr_loop). En una isla ya hecha: /function dke:isl/cherry (20 intentos mas) o /function dke:isl/reset.
- Mod BEI DPB 3.1.2-dpb7: los withers del datapack (raid de Set of Fools y la intro de la Chaos Prison) no muestran barra de vida; los demas son vanilla.

[Ultimate v175]
- Warden de la raid arreglado: ya ataca (antes se le cambiaban datos cada segundo y perdia al objetivo; ahora enfado y espera de excavar cada 50 s, raid/bw_anger). Al acabar los mobs de la oleada 5 baja al suelo junto al pincho y se libera (raid/bs_free).
- Ghasts y blazes de la raid: 200 de vida (raid/lift) y disparan el doble: bola de fuego extra por script (ghast cada 60 ticks, blaze rafaga de 3 cada 100) hacia el jugador mas cercano a 64 bloques (raid/hs_*).
- Cristales de las torres de Set of Fools dentro de una jaula de obsidiana desde el inicio de la raid; al liberarse el wither (oleada 7) se quita y los cristales se pueden romper (raid/cg_on, cg_off, $cv dke.raid).

[Ultimate v174]
- El warden de la raid ya no se mete bajo tierra para desaparecer (raid/bw_anger renueva dig_cooldown cada segundo).
- Sin barra de vida de las oleadas (dke:raid oculta en la raid y al final de Set of Fools).
- Una sola barra en Set of Fools: cuenta las torres activas (cristales, 4) y baja al destruirlas (compat/phase_bar, phase_apply).
- Estanques y rio: el agua pasa a cristal tintado azul en vez de lana azul claro (isl/sof, isl/rv_l; tags isl_soil/isl_rvok/isl_rvclr).
