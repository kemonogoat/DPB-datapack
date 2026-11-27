Dragon Prime Battle - Ultimate v129 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v129]
- NUEVO FURIOUS BLAST (id 30, dke:fbl/*, interruptor $p2fbl, forzar dke:force/furious_blast): BLAST original ($fur dke.lzr=1) y en cada impacto el suelo se vuelve obsidiana/obsidiana llorosa (radio 3,5) con grietas moradas; quemadura de 5 cada 1 s al pisarla; dura 7 s y se encoge rapido de fuera adentro. Cada impacto lanza 5 minas que vuelan y al caer se vuelven minas de Mines Blaze (dke.cr.mn, 30 s, mismo dano).

[Ultimate v128]
- UGLY IMPACT: onda expansiva rosa mas pequena y suave: 20 fotogramas, radio 0,5 a 10 (= area de aviso) (ui/wave, ui/wf_1..20). Las espadas hacen dano (30, radio 3) durante todo el giro hacia el impacto (t=11..50), no solo al final.

[Ultimate v127]
- UGLY IMPACT: la X de espadas es 50% mas grande (modelo 6,75, cruce a 3,9 de alto, hitbox x1,5). Quitadas las particulas amarillas y rojas del impacto (llamas, polvo, grietas del suelo): ahora una ONDA EXPANSIVA ROSA (ui/wave: anillo en el aire y en el suelo, radio 2 a 16 en 8 ticks, hojas de cerezo y sonic boom agudo).

[Ultimate v126]
- UGLY IMPACT mejorado: las 2 espadas aparecen lejos (20 bloques, estallido rosa/portal) y se acercan GIRANDO con estela rosa hasta cruzarse en X (ui/wait, sw_pop, sw_tick); su hoja ya corta en los ultimos 10 ticks. Aviso de runas moradas en el suelo que parpadea en blanco al final (ui/rp). Al chocar: metralla de 16 espadas diminutas SIN dano (ui/minis, mini, mini_tick) y grieta en el aire blanca/morada que suelta portal del End 3 s (ui/rift, rift_draw, rift_tick). Sonidos vanilla en capas. Quitados ui/wait_1..3 y ui/trail*.

[Ultimate v125]
- NOMBRE: el datapack pasa a llamarse "Dragon Prime Battle" (carpeta datapacks/Dragon Prime Battle). Resourcepack unico "EPB Resources" (Ender Prime Battle): junta los 3 DKE_resourcepack_*_v359 (mismas IDs de sonido y custom_model_data, rutas por fase; regenerado con los sonidos nuevos de Prime).
- JUNTADOS los arreglos de la v116 de la otra sesion: barras de vida arriba sin hueco (compat/bar_keep, bar_reveal), balas de shulker rectas (dke:sb/*), zona de musica +-192 (predicado dke:music_zone), relanzar musica al volver al mundo (music/rejoin, dke.left), raid sin cortes (rm_set5/7/9, rm_adv), tema de Chimera para quien llega tarde (dke.cbm), fades con macros (music/clip_pf, clip_rf, clip_ff).
