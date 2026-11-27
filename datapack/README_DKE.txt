Dragon Prime Battle - Ultimate v126 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v126]
- UGLY IMPACT mejorado: las 2 espadas aparecen lejos (20 bloques, estallido rosa/portal) y se acercan GIRANDO con estela rosa hasta cruzarse en X (ui/wait, sw_pop, sw_tick); su hoja ya corta en los ultimos 10 ticks. Aviso de runas moradas en el suelo que parpadea en blanco al final (ui/rp). Al chocar: metralla de 16 espadas diminutas SIN dano (ui/minis, mini, mini_tick) y grieta en el aire blanca/morada que suelta portal del End 3 s (ui/rift, rift_draw, rift_tick). Sonidos vanilla en capas. Quitados ui/wait_1..3 y ui/trail*.

[Ultimate v125]
- NOMBRE: el datapack pasa a llamarse "Dragon Prime Battle" (carpeta datapacks/Dragon Prime Battle). Resourcepack unico "EPB Resources" (Ender Prime Battle): junta los 3 DKE_resourcepack_*_v359 (mismas IDs de sonido y custom_model_data, rutas por fase; regenerado con los sonidos nuevos de Prime).
- JUNTADOS los arreglos de la v116 de la otra sesion: barras de vida arriba sin hueco (compat/bar_keep, bar_reveal), balas de shulker rectas (dke:sb/*), zona de musica +-192 (predicado dke:music_zone), relanzar musica al volver al mundo (music/rejoin, dke.left), raid sin cortes (rm_set5/7/9, rm_adv), tema de Chimera para quien llega tarde (dke.cbm), fades con macros (music/clip_pf, clip_rf, clip_ff).

[Ultimate v124]
- ARREGLO: ~30 funciones no cargaban (UGLY IMPACT, TOWERTRIDENT, GHASTMINE, FURIOUS SHOT, SNIPER TOWER, RAIN AMETHYST, REAPER, EVOLVED VORTEX, ABYSSAL CHARGES, HYPERCHARGE, vfx/lng, BLAST fray, FISSION grande, TNT de Chaos Prison): "matches a|b" pasa a una linea por valor; lineas "$" sin variables; dust con scale > 4; entity_effect sin color; escape \u0027.
- MODO TEST en las 3 fases: Chaos Prison tampoco lanza pasivos ni zonas de peligro (f1/run).

[Ultimate v123]
- MODO TEST arreglado: tambien bloquea los lanzadores propios de GRAVITY-SHOCK, OMNI-TRIDENT, BLAST, VIRTUE, ENDER BLADE, FURIOUS HYPERCHARGE (p2/sq_done) y Crystal Raid (solo con force, $crf); pone $p2off = 1 (sin ataques de TRU.E, del tipo de dragon, cristales lanzadores ni pilares).

[Ultimate v122]
- GOLDEN SPEAR: marca dorada en el suelo donde caera, columna de luz al caer y chispas doradas al clavarse (gsp/fall_fx, col).
- DEATHSTRIKE: el kanji se deshace en ceniza (ds/ash, ash_end), espiral roja doble en el laser (ds/bm_sp), grietas rojas en el suelo (vfx/lng dke.lng.rc).
- FURIOUS DIVE: estela roja de los dragones espejo, anillos rojos bajo los ojos, explosion central con onda roja (p2/fd_boom_fx), haz de end_gateway en los faros.
- FURIOUS HYPERCHARGE: aura del mutante, barra de carga sobre el (hc/bar_*), explosion de transicion (hc/go_fx).
