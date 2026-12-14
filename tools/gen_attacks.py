#!/usr/bin/env python3
# DPB mod 1.0.69: pone en cada ataque su nombre, su fase y lo que hace: cabecera en la funcion de entrada y una linea
# "parte de" en las funciones de su carpeta; escribe docs/ATAQUES.md (tabla de todos los ataques, tambien los de Java).
# Se puede repetir: quita antes las lineas que puso / ejecutor: a mano / forzar: python3 -I kit/tools/gen_attacks.py repo
import os, sys

ROOT = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else 'repo')
FN = os.path.join(ROOT, 'mod/src/main/resources/data/dke/function')
TAG = '# DPB mod 1.0.69: '
PR, FU, CP, TW = 'Prime (fase 3)', 'Prime (fase 3), FURIOUS', 'Chaos Prison (fase 1)', 'Torres (Chaos Prison y Prime)'
SOF = 'Set of Fools (fase 0)'

# (funcion de entrada, nombre, fase, id, ejecutor, forzar, que hace)
A = [
    # --- Prime: planificador p2/sched + p2/sq_pick ($pk dke.sq) ---
    ('grid/start', 'ENDER GRID', PR, '1', 'dragon', 'ender_grid', 'oleadas de una cuadricula de rayos que aparece en lo alto, se queda 1 s quieta y cae 2 s; al caer sale la siguiente'),
    ('ebl/start', 'ENDER BLADE', PR, '2', 'dragon', 'ender_blade', 'espadas de ender que cortan en X alrededor del jugador; QTE propio (/dpbqte, W 12 veces en 60 ticks) para bloquearlas'),
    ('gsh/start', 'GRAVITY-SHOCK', PR, '3', 'dragon', 'gravity_shock', 'dive de TRU.E; al tocar suelo, onda de gravedad que tira a los jugadores hacia el impacto'),
    ('vrt/start_v', 'VIRTUE-V', PR, '4', 'dragon', 'virtue_v', 'figura en el suelo bajo el jugador, beacon de 3 s y luego el rayo avanza hacia el jugador'),
    ('vrt/start', 'VIRTUE-H', PR, '5', 'dragon', 'virtue_h', 'rayo horizontal (estilo Virtues de ULTRAKILL) que barre la isla hacia el jugador'),
    ('lzr/start', 'BLAST', PR, '6', 'dragon', 'blast', 'el dragon carga un sello y dispara un rayo de energia que estalla en el suelo con onda'),
    ('p2/dsd_start', 'DIVE COMBO (TRIPLE DIVE + SUPER DIVE)', PR, '9', 'dragon', 'dive_combo', 'triple dive de TRU.E y al acabar un SUPER DIVE con rugido'),
    ('p2/chg_go', 'ABYSSAL CHARGES', PR, '10', 'dragon', '-', '6 cargas de fuego morado de radios y velocidades distintas en unos 2,5 s'),
    ('rpr/start', 'REAPER', PR, '11', 'dragon', 'reaper', 'marca a un jugador, dispara un laser sin dano; si le da, 5 tajos de ENDER BLADE que ya no se esquivan'),
    ('trn/start', 'BLACK HOLE (TORNADO)', PR, '12', 'dragon', 'blackhole', 'dispara una carga de viento; donde cae nace un agujero negro (aviso 2 s + 15 s activo) que atrae (Java BlackHole)'),
    ('tt/start', 'TOWERTRIDENT', PR, '13', 'dragon (solo marca)', 'towertrident', '3 torres disparan tridentes; de cada tridente clavado sale un cable a su torre que quema 7 s'),
    ('gm/start', 'GHASTMINE', PR, '14', 'dragon', 'ghastmine', 'deja un rastro de 3 ghasts (uno cada 3 s) que viven por su cuenta'),
    ('fi/start', 'ENDER FISSION', PR, '15', 'dragon', 'ender_fission', 'teletransporte hacia un jugador, 5 s quieto con un cubo de 30x30x30 marcado y explosion de 100 de dano dentro'),
    ('ev/start', 'EVOLVED VORTEX', PR, '16', 'dragon', 'evolved_vortex', 'tridente negro; donde cae, vortice con columna de humo y 5 beacons negros que giran y se alejan'),
    ('mgd/start', 'MEGADIVE', PR, '38', 'dragon', 'megadive', 'sube muy alto, 2 s de aviso en el suelo y cae en vertical: onda, explosion y temblor (Java MegaDive)'),
    ('fs/start', 'FURIOUS SHOT', FU, '20', 'dragon', 'furious_shot', '3 dodges seguidos; en cada uno deja 3 shulkers que apuntan 0,8 s y disparan una vez'),
    ('stw/start', 'SNIPER TOWER', PR, '21', 'dragon', 'sniper_tower', 'una torre genera un blaze (fuego) o breeze (hielo) que dispara 10 veces y muere'),
    ('vrt/start_fh', 'FURIOUS VIRTUE-H', FU, '22', 'dragon', 'furious_virtue_h', 'VIRTUE-H con 4 rayos paralelos extra a +-9 y +-18 bloques'),
    ('vrt/start_fv', 'FURIOUS VIRTUE-V', FU, '26', 'dragon', 'furious_virtue_v', 'VIRTUE-V con 3 beacons (centro al jugador, +-30 grados) al doble de velocidad'),
    ('sk/start', 'SHOCKTRAIN', PR, '23', 'dragon', 'shocktrain', 'marca a un jugador y 1 s despues una franja de laser de 2 bloques que pasa 10 bloques del punto y se ramifica'),
    ('p2/fd_start', 'FURIOUS DIVE', FU, '24', 'dragon', 'furious_dive', '3 rondas de 3 dives, rugido, dive central con explosion de creeper mutante y 8 beacons'),
    ('fi/ff_start', 'FURIOUS FISSION', FU, '25', 'dragon', 'furious_fission', '3 ENDER FISSION seguidas; la 3.a con cubo de 60x60x60, 10 s y 10 golden spears'),
    ('ui/start', 'UGLY IMPACT', PR, '27', 'dragon', 'ugly_impact', '3 veces: area de radio 10 en un jugador y 2 s despues 2 espadas se cruzan en X con onda (Java UglyBlades)'),
    ('mb/start', 'METEOR BURST', PR, '28', 'dragon', 'meteor_burst', '6 cargas de fuego magico orbitan al dragon 2 s y luego salen hacia los jugadores'),
    ('ra/start', 'RAIN AMETHYST', PR, '29', 'dragon', 'rain_amethyst', '3 racimos de amatista (1 al jugador mas cercano, 2 al azar); el que acierta crea un shulker'),
    ('fbl/start', 'FURIOUS BLAST', FU, '30', 'dragon', 'furious_blast', 'BLAST con suelo de obsidiana agrietada que quema y minas en cada impacto'),
    ('sd/start', 'SOUL DRILL', PR, '31', 'dragon', 'soul_drill', 'dispara una esfera al suelo y alli se forma un taladro de almas'),
    ('fdr/start', 'FURIOUS DRILL', FU, '32', 'dragon', 'furious_drill', 'SOUL DRILL con grietas al doble (reusa sd/)'),
    ('osl/start', 'OBSIDIAN DISK', PR, '33', 'dragon', 'obsidian_disk', 'disco de obsidiana giratorio de 7 bloques a ras de suelo que sigue solo'),
    ('fdk/start', 'FURIOUS DISK', FU, '34', 'dragon', 'furious_disk', '3 discos que bajan al suelo, van a las puntas de un triangulo y estallan en bloques de magma'),
    ('edh/start', 'EYE DASH', PR, '35', 'dragon', 'eye_dash', 'ojo de ender con rueda de engranaje que carga y recorre el suelo, explota y se parte'),
    ('edh/fstart', 'FURIOUS EYE DASH', FU, '36', 'dragon', 'furious_eye_dash', 'EYE DASH con obsidiana llorosa, rastro de magma y 3 choques (creeper, creeper cargado, volcan)'),
    ('ebt/start', 'ENDERBITE', PR, '37', 'dragon', 'enderbite', 'ruge, embiste al jugador mas cercano, lo agarra con la boca, lo muerde 3 veces y lo suelta (Java EnderBite)'),
    # --- Prime: fuera de la bolsa ---
    ('sdv/start', 'SUPER DIVE', PR, '-', 'dragon', 'super_dive', 'carga y dive de TRU.E; al impactar, onda vertical y horizontal y 3 beacons hacia el jugador (tambien lo lanza DragonBrain)'),
    ('ds/pre', 'DEATHSTRIKE', PR + ' al 66 % y 33 %', '-', 'dragon', 'deathstrike', '2 laseres dibujan figuras simetricas en el suelo (Java DeathRoutes); el dragon es invulnerable mientras'),
    ('hc/start', 'FURIOUS HYPERCHARGE', FU, '-', 'dragon', 'furious_hypercharge', 'enderman mutante; si no muere en 60 s, cadena de 5 ENDER GRID, 8 ataques, FURIOUS FISSION y dive final'),
    ('omt/start', 'OMNI-TRIDENT / CORONA SHOTGUN', PR, '-', 'dragon', 'omnitrident', 'cada vez que acaba su enfriamiento (aunque haga otro ataque): corona giratoria de tridentes que se lanzan, o (50 %) CORONA SHOTGUN'),
    ('gsp/atk_start', 'GOLDEN SPEAR', PR, '-', 'global', 'golden_spear', '5 oleadas (cada 30 ticks) de lanzas doradas sobre cada jugador'),
    ('dg/go', 'DODGE', PR, '-', 'dragon', 'dodge', 'esquiva rapida con onda sonica (DragonBrain.dodgeFx)'),
    # --- Chaos Prison: f1/cycle -> f1/atk_tick ($a dke.f1) ---
    ('f1/a1', 'WITHER STREAM', CP, 'a1', 'dragon', 'cp/a1', 'chorro de calaveras wither al jugador; cada 10, escopeta de 5'),
    ('f1/a2', 'SHULKER VOLLEY', CP, 'a2', 'dragon', 'cp/a2', '12 balas de shulker rectas hacia el jugador, una cada 4 ticks'),
    ('f1/a3', 'BLIND SHOT', CP, 'a3', 'dragon', 'cp/a3', 'bola de fuego ultra de TRU.E hacia el jugador mas cercano'),
    ('f1/a4', 'TRU.E LASER', CP, 'a4', 'dragon', 'cp/a4', 'el laser de TRU.E (bosstime 2001; vfx.client.TeLaser)'),
    ('f1/a5', 'WIND BARRAGE', CP, 'a5', 'dragon', 'cp/a5', 'cargas de viento hacia el jugador mas lejano'),
    ('f1/a6', 'LANDMINES', CP, 'a6', 'dragon', 'cp/a6', 'vuelve a poner las minas en 8 puntos fijos alrededor del centro'),
    ('f1/a7', 'DOUBLE TRU.E LASER', CP, 'a7', 'dragon', 'cp/a7', 'dos laseres de TRU.E seguidos'),
    ('f1/a8', 'THUNDER MARK', CP, 'a8', 'dragon', 'cp/a8', '4 marcas de rayo sobre cada jugador, cada 1 s'),
    ('f1/a9', 'SONIC BOOM x3', CP, 'a9', 'dragon', 'cp/a9', '3 sonic booms: 2 s siguiendo, 1 s fijo y dispara'),
    ('f1/a10', 'SONIC BOOM x5', CP, 'a10', 'dragon', 'cp/a10', '5 sonic booms a puntos cerca del jugador mas lejano'),
    ('f1/a11', 'TOWER BEACONS', CP, 'a11', 'dragon', 'cp/a11', 'las torres marcan al dragon 5 s y el dragon lanza 5 rafagas de 5 beacons'),
    ('f1/a12', 'CREEPER MARK', CP, 'a12', 'dragon', 'cp/a12', '3 veces marca al jugador mas lejano y deja un creeper inmovil'),
    ('f1/a13', 'HYPERCHARGE (CP)', CP, 'a13', 'dragon', 'cp/a13', 'ghast inmovil 12 s sobre el dragon; si no muere, 3 laseres de TRU.E, calaveras y escopeta'),
    ('f1/a14', 'WITHER BURST', CP, 'a14', 'dragon', 'wither_burst_dragon', '5 rafagas de 5 calaveras wither en abanico'),
    ('f1/a15', 'FIRE BARRAGE', CP, 'a15', 'dragon', 'fire_barrage_dragon', '10 cargas igneas, una cada 0,3 s'),
    ('f1/a16', 'FANG LINES', CP, 'a16', 'dragon', 'fang_lines_dragon', '5 lineas de colmillos de evoker hacia el jugador mas lejano'),
    ('f1/a17', 'FANG CROSS', CP, 'a17', 'dragon', 'fang_cross_dragon', 'un + de colmillos sobre el jugador que se cierra hacia el centro'),
    ('f1/a19', 'ARROW RAIN', CP, 'a19', 'dragon', 'arrow_rain_dragon', 'marca 6 puntos y cae una lluvia de flechas en cada uno'),
    ('cpn/a20', 'SHULKERS', CP, 'a20', 'dragon', 'cp/a20', '6 balas de shulker teledirigidas en anillo'),
    ('cpn/a21', 'ARROW STORM', CP, 'a21', 'dragon', 'cp/a21', '20 flechas Poder 5 al jugador mas cercano, una por tick'),
    ('cpn/a22', 'GROUND SWORDS', CP, 'a22', 'dragon', 'cp/a22', '20 veces se marca el suelo bajo cada jugador y 1 s despues sale una espada'),
    ('cpn/a23', 'SWEEP LASER', CP, 'a23', 'dragon', 'cp/a23', 'laser grueso que barre 140 grados pasando por el jugador (CpLasers dlaser)'),
    ('cpn/a25', 'BABY JOCKEY', CP, 'a25', 'dragon', 'cp/a25', 'zombie bebe con creeper cargado que explota a los 10 s'),
] + [('cpn/a%d' % i, n, CP, 'a%d' % i, 'dragon', 'cp/a%d' % i, d + ' (Java PrisonAttacks)') for i, n, d in [
    (26, 'SLAM', '3 ondas que salen del suelo bajo la jaula; se esquivan saltando'),
    (27, 'METEORS', '16 meteoritos con marca en el suelo, la mitad sobre jugadores'),
    (28, 'END RODS', '3 anillos de varas del End que brotan del suelo hacia fuera'),
    (29, 'SERVANTS', '3 sirvientes de un tipo al azar junto a cada jugador (max 3)'),
    (30, 'BOUNCE', '3 pulsos; quien esta en el suelo sale despedido hacia arriba'),
    (31, 'SONIC BOOM', '3 rayos sonicos a jugadores en el suelo'),
    (32, 'IGLOO', 'cupula de hielo sobre hasta 3 jugadores; al romperse congela a quien siga dentro'),
    (33, 'SPELL', 'al azar: colmillos que se cierran, levitacion o 3 vex por jugador'),
    (34, 'LASER', '2 haces opuestos que barren el suelo dando una vuelta entera'),
    (35, 'FIREBALLS', '10 bolas de fuego que estallan al chocar'),
    (36, 'THUNDER', '3 tandas de rayos con marca previa'),
    (37, 'MISSILES', '6 cohetes que suben y caen sobre marcas en el suelo'),
    (38, 'AMETHYSTS', '3 rafagas de amatistas que persiguen un poco a los jugadores'),
    (39, 'LASERS + WAVE', 'un laser por jugador (max 5) que lo persigue y al final una onda desde la jaula')]] + [
    # --- Torres: f1/towers -> f1/tower_tick ($ta dke.f1) ---
    ('f1/t1', 'TOWER SONIC', TW, 't1', 'cristal torre', 'cp/t1', 'marca que sigue al jugador por el suelo y sonic boom desde la torre'),
    ('f1/t2', 'TOWER SKULLS', TW, 't2', 'cristal torre', 'cp/t2', 'calaveras wither hacia el jugador mas lejano'),
    ('f1/t3', 'TOWER EYES', TW, 't3', 'cristal torre', 'cp/t3', 'ojos lanzados al jugador; al acabar, escopeta de 5 calaveras'),
    ('f1/t4', 'OBSIDIAN RING', TW, 't4', 'cristal torre', 'cp/t4', 'anillo de muros de obsidiana durante 10 s'),
    ('f1/t7', 'TOWER SONIC x2', TW, 't7', 'cristal torre', 'cp/t7', 'dos sonic booms seguidos como t1'),
    ('f1/t8', 'FANG WAVE', TW, 't8', 'cristal torre', 'cp/t8', 'ola de colmillos que viaja de la torre al jugador'),
    ('f1/t10', 'TOWER LASER (apagado)', TW, 't10', 'cristal torre', 'cp/t10', 'laser del DKE; desactivado, acaba al momento'),
    ('f1/t12', 'ANTIGRAVITY', TW, 't12', 'cristal torre', 'cp/t12', 'columna de levitacion de 9x9 durante 4 s'),
    ('f1/t13', 'PORTAL', TW, 't13', 'cristal torre', 'cp/t13', 'teletransporta hasta 3 jugadores junto a otro cristal'),
    ('f1/t14', 'FIERY', TW, 't14', 'cristal torre', 'cp/t14', 'aura de fuego (3 de dano, radio 3,5) durante 4 s'),
    ('f1/t15', 'SCULK VERTICAL', TW, 't15', 'cristal torre', 'cp/t15', '5 circulos en el suelo y laseres hacia arriba con ondas del warden'),
    ('f1/t16', 'SONIC FAN', TW, 't16', 'cristal torre', 'cp/t16', 'abanico vertical de 7 sonic booms'),
    ('f1/t17', 'SCULK VERTICAL x5', SOF, 't17', 'cristal torre', 'cp/t17', '5 ciclos de SCULK VERTICAL con marca que salta'),
    ('f1/t19', 'WIND MINES', TW, 't19', 'cristal torre', 'cp/t19', '5 minas alrededor del jugador que estallan en cargas de viento'),
    ('f1/t20', 'PILLAGERS', TW, 't20', 'cristal torre', 'cp/t20', '2 saqueadores inmoviles con ballesta multishot'),
    ('f1/t21', 'BEACON SHOT', TW, 't21', 'cristal torre', 'cp/t21', 'un beacon desde la base de la torre al jugador mas lejano'),
    ('f1/t22', 'WITHER SKELETONS', TW, 't22', 'cristal torre', 'cp/t22', '2 esqueletos wither que desaparecen a los 30 s'),
    ('f1/t23', 'ARROW SHOTGUN', TW, 't23', 'cristal torre', 'cp/t23', '5 escopetas de 10 flechas al jugador mas cercano'),
    ('f1/t24', 'WITHER BURST (torre)', TW, 't24', 'cristal torre', 'wither_burst_tower', '5 rafagas de 5 calaveras en abanico'),
    ('f1/t25', 'FIRE BARRAGE (torre)', TW, 't25', 'cristal torre', 'fire_barrage_tower', '10 cargas igneas, una cada 0,3 s'),
    ('f1/t26', 'FANG LINES (torre)', TW, 't26', 'cristal torre', 'fang_lines_tower', '5 lineas de colmillos seguidas'),
    ('f1/t27', 'FANG CROSS (torre)', TW, 't27', 'cristal torre', 'fang_cross_tower', 'un + de colmillos que se cierra'),
    ('f1/t29', 'ARROW RAIN (torre)', TW, 't29', 'cristal torre', 'arrow_rain_tower', '6 puntos marcados y lluvia de flechas'),
    ('f1/t30', 'BOW TOWER', TW, 't30', 'cristal torre', 'bow_tower', 'arco que dispara 10 flechas Poder 5 y Empuje 2'),
    ('f1/t31', 'CRYSTAL LASER', TW, 't31', 'cristal torre', 'cp/t31', 'cristal extra sobre la torre que dispara el laser de TRU.E'),
]
# ataques de Java sin funcion propia (solo para la tabla)
JAVA = [
    ('BILINEAR BOUNCING', PR, '18', 'dpbhook bouncing bi', 'bilinear_bouncing', 'bolas que rebotan en una matriz de paredes (ai.dragon.Bouncing)'),
    ('TRILINEAR BOUNCING', PR, '19', 'dpbhook bouncing tri', 'trilinear_bouncing', 'como BILINEAR con techo (ai.dragon.Bouncing)'),
    ('THE FINAL ROAR', 'The Final Roar (fase 4)', '-', 'dpbhook roar', '-', 'pilar de luz, meteoritos y grietas; solo muere con un golpe cuerpo a cuerpo (ai.dragon.FinalRoar)'),
] + [('COFRE: ' + n, SOF, '-', 'dpbhook chest ' + k, '-', d + ' (island.RaidChest/ChestAttacks)') for n, k, d in [
    ('EYE DASH', 'eye', 'eye dash del cofre, oleada 1'), ('SWORDS', 'swords', '5 espadas, oleada 2'), ('CHEST BEAM', 'laser', 'laser verde, oleada 3'),
    ('TORNADO', 'tornado', 'tornado, oleada 4'), ('RANDOM RAIN', 'rain', 'lluvia de objetos, oleada 5'), ('BUMERANXE', 'axe', '3 hachas bumeran, oleada 6'),
    ('LITTLE SUPPORT', 'support', 'aura de apoyo a los mobs, oleada 7'), ('SPIKES', 'spikes', 'pinchos')]]

# carpetas o prefijos de un solo ataque (o de una familia) -> etiqueta
PARTS = {
    'grid/': 'ENDER GRID (Prime)', 'ebl/': 'ENDER BLADE (Prime)', 'gsh/': 'GRAVITY-SHOCK (Prime)',
    'vrt/': 'VIRTUE V/H y FURIOUS VIRTUE (Prime)', 'lzr/': 'BLAST y FURIOUS BLAST (Prime)', 'fbl/': 'FURIOUS BLAST (Prime)',
    'rpr/': 'REAPER (Prime)', 'trn/': 'BLACK HOLE (Prime)', 'tt/': 'TOWERTRIDENT (Prime)', 'gm/': 'GHASTMINE (Prime)',
    'fi/': 'ENDER FISSION y FURIOUS FISSION (Prime)', 'ev/': 'EVOLVED VORTEX (Prime)', 'fs/': 'FURIOUS SHOT (Prime)',
    'stw/': 'SNIPER TOWER (Prime)', 'sk/': 'SHOCKTRAIN (Prime)', 'ui/': 'UGLY IMPACT (Prime)', 'mb/': 'METEOR BURST (Prime)',
    'ra/': 'RAIN AMETHYST (Prime)', 'sd/': 'SOUL DRILL y FURIOUS DRILL (Prime)', 'fdr/': 'FURIOUS DRILL (Prime)',
    'osl/': 'OBSIDIAN DISK (Prime)', 'fdk/': 'FURIOUS DISK (Prime)', 'edh/': 'EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)',
    'ebt/': 'ENDERBITE (Prime)', 'mgd/': 'MEGADIVE (Prime)', 'sdv/': 'SUPER DIVE (Prime)', 'ds/': 'DEATHSTRIKE (Prime)',
    'hc/': 'FURIOUS HYPERCHARGE (Prime)', 'omt/': 'OMNI-TRIDENT / CORONA SHOTGUN (Prime)', 'gsp/': 'GOLDEN SPEAR (Prime)',
    'dg/': 'DODGE (Prime)', 'dvx/': 'DIVE COMBO (Prime)', 'p2/fd_': 'FURIOUS DIVE (Prime)', 'p2/chg_': 'ABYSSAL CHARGES (Prime)',
    'p2/dsd_': 'DIVE COMBO (Prime)', 'cr/': 'CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)', 'rc/': 'EYE DASH del cofre (Set of Fools)',
}
for i, n, *_ in A:
    if i.startswith('f1/a') or i.startswith('f1/t'):
        PARTS[i + '_'] = n + (' (Chaos Prison)' if '/a' in i else ' (torres)')


def strip(lines):
    return [l for l in lines if not l.startswith(TAG + 'ATAQUE') and not l.startswith(TAG + 'parte de')]


def read(path):   # respeta CRLF/LF del archivo
    raw = open(path, encoding='utf-8', newline='').read()
    nl = '\r\n' if '\r\n' in raw else '\n'
    return raw.split(nl), nl


def edit(path, head):
    L, nl = read(path)
    open(path, 'w', encoding='utf-8', newline='').write(nl.join(head + strip(L)))


entries = {}
for i, n, ph, idn, ex, fz, d in A:
    p = os.path.join(FN, i + '.mcfunction')
    if not os.path.exists(p):
        print('falta', i)
        continue
    entries[i] = 1
    force = f'/dpb attack {fz}' if fz != '-' else 'automatico'
    edit(p, [f'{TAG}ATAQUE {n} | {ph} | id {idn}',
             f'{TAG}ATAQUE que hace: {d} / ejecutor: {ex} / forzar: {force}'])
n_parts = 0
for dp, _, fs in os.walk(FN):
    for f in fs:
        if not f.endswith('.mcfunction'):
            continue
        rel = os.path.relpath(os.path.join(dp, f), FN)[:-11].replace(os.sep, '/')
        if rel in entries:
            continue
        lab = None
        for k in sorted(PARTS, key=len, reverse=True):
            if rel.startswith(k):
                lab = PARTS[k]
                break
        p = os.path.join(dp, f)
        if lab:
            edit(p, [f'{TAG}parte de {lab}'])
            n_parts += 1
        else:   # quitar restos si una carpeta deja de estar en la lista
            L, nl = read(p)
            if strip(L) != L:
                open(p, 'w', encoding='utf-8', newline='').write(nl.join(strip(L)))

o = ['# Ataques de Dragon Prime Battle', '', 'Generado por `tools/gen_attacks.py` (los datos estan alli; no editar a mano).',
     'Forzar cualquiera: `/dpb attack <nombre>` (= `dke:force/<nombre>`). Prime: id en `$pk dke.sq`; Chaos Prison: `$a dke.f1`; torres: `$ta dke.f1`.', '']
for title, filt in [('Prime (fase 3)', lambda r: r[2].startswith('Prime')), ('Chaos Prison (fase 1)', lambda r: r[2] == CP),
                    ('Torres', lambda r: r[2] in (TW, SOF))]:
    o += [f'## {title}', '', '| id | Nombre | Fase | Entrada | Forzar | Que hace |', '|---|---|---|---|---|---|']
    for i, n, ph, idn, ex, fz, d in A:
        if filt((i, n, ph)):
            o.append(f'| {idn} | {n} | {ph} | `{i}` | `{fz}` | {d} |')
    o.append('')
o += ['## Ataques hechos en Java', '', '| id | Nombre | Fase | Gancho | Forzar | Que hace |', '|---|---|---|---|---|---|']
for n, ph, idn, hk, fz, d in JAVA:
    o.append(f'| {idn} | {n} | {ph} | `{hk}` | `{fz}` | {d} |')
os.makedirs(os.path.join(ROOT, 'docs'), exist_ok=True)
open(os.path.join(ROOT, 'docs/ATAQUES.md'), 'w').write('\n'.join(o) + '\n')
print(f'{len(entries)} ataques con cabecera, {n_parts} funciones marcadas como parte de un ataque')
