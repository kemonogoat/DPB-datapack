# Ataques de Dragon Prime Battle

Generado por `tools/gen_attacks.py` (los datos estan alli; no editar a mano).
Forzar cualquiera: `/dpb attack <nombre>` (= `dke:force/<nombre>`). Prime: id en `$pk dke.sq`; Chaos Prison: `$a dke.f1`; torres: `$ta dke.f1`.

## Prime (fase 3)

| id | Nombre | Fase | Entrada | Forzar | Que hace |
|---|---|---|---|---|---|
| 1 | ENDER GRID | Prime (fase 3) | `grid/start` | `ender_grid` | oleadas de una cuadricula de rayos que aparece en lo alto, se queda 1 s quieta y cae 2 s; al caer sale la siguiente |
| 2 | ENDER BLADE | Prime (fase 3) | `ebl/start` | `ender_blade` | espadas de ender que cortan en X alrededor del jugador; QTE propio (/dpbqte, W 12 veces en 60 ticks) para bloquearlas |
| 3 | GRAVITY-SHOCK | Prime (fase 3) | `gsh/start` | `gravity_shock` | dive de TRU.E; al tocar suelo, onda de gravedad que tira a los jugadores hacia el impacto |
| 4 | VIRTUE-V | Prime (fase 3) | `vrt/start_v` | `virtue_v` | figura en el suelo bajo el jugador, beacon de 3 s y luego el rayo avanza hacia el jugador |
| 5 | VIRTUE-H | Prime (fase 3) | `vrt/start` | `virtue_h` | rayo horizontal (estilo Virtues de ULTRAKILL) que barre la isla hacia el jugador |
| 6 | BLAST | Prime (fase 3) | `lzr/start` | `blast` | el dragon carga un sello y dispara un rayo de energia que estalla en el suelo con onda |
| 9 | DIVE COMBO (TRIPLE DIVE + SUPER DIVE) | Prime (fase 3) | `p2/dsd_start` | `dive_combo` | triple dive de TRU.E y al acabar un SUPER DIVE con rugido |
| 10 | ABYSSAL CHARGES | Prime (fase 3) | `p2/chg_go` | `-` | 6 cargas de fuego morado de radios y velocidades distintas en unos 2,5 s |
| 11 | REAPER | Prime (fase 3) | `rpr/start` | `reaper` | marca a un jugador, dispara un laser sin dano; si le da, 5 tajos de ENDER BLADE que ya no se esquivan |
| 12 | BLACK HOLE (TORNADO) | Prime (fase 3) | `trn/start` | `blackhole` | dispara una carga de viento; donde cae nace un agujero negro (aviso 2 s + 15 s activo) que atrae (Java BlackHole) |
| 13 | TOWERTRIDENT | Prime (fase 3) | `tt/start` | `towertrident` | 3 torres disparan tridentes; de cada tridente clavado sale un cable a su torre que quema 7 s |
| 14 | GHASTMINE | Prime (fase 3) | `gm/start` | `ghastmine` | deja un rastro de 3 ghasts (uno cada 3 s) que viven por su cuenta |
| 15 | ENDER FISSION | Prime (fase 3) | `fi/start` | `ender_fission` | teletransporte hacia un jugador, 5 s quieto con un cubo de 30x30x30 marcado y explosion de 100 de dano dentro |
| 16 | EVOLVED VORTEX | Prime (fase 3) | `ev/start` | `evolved_vortex` | tridente negro; donde cae, vortice con columna de humo y 5 beacons negros que giran y se alejan |
| 38 | MEGADIVE | Prime (fase 3) | `mgd/start` | `megadive` | sube muy alto, 2 s de aviso en el suelo y cae en vertical: onda, explosion y temblor (Java MegaDive) |
| 20 | FURIOUS SHOT | Prime (fase 3), FURIOUS | `fs/start` | `furious_shot` | 3 dodges seguidos; en cada uno deja 3 shulkers que apuntan 0,8 s y disparan una vez |
| 21 | SNIPER TOWER | Prime (fase 3) | `stw/start` | `sniper_tower` | una torre genera un blaze (fuego) o breeze (hielo) que dispara 10 veces y muere |
| 22 | FURIOUS VIRTUE-H | Prime (fase 3), FURIOUS | `vrt/start_fh` | `furious_virtue_h` | VIRTUE-H con 4 rayos paralelos extra a +-9 y +-18 bloques |
| 26 | FURIOUS VIRTUE-V | Prime (fase 3), FURIOUS | `vrt/start_fv` | `furious_virtue_v` | VIRTUE-V con 3 beacons (centro al jugador, +-30 grados) al doble de velocidad |
| 23 | SHOCKTRAIN | Prime (fase 3) | `sk/start` | `shocktrain` | marca a un jugador y 1 s despues una franja de laser de 2 bloques que pasa 10 bloques del punto y se ramifica |
| 24 | FURIOUS DIVE | Prime (fase 3), FURIOUS | `p2/fd_start` | `furious_dive` | 3 rondas de 3 dives, rugido, dive central con explosion de creeper mutante y 8 beacons |
| 25 | FURIOUS FISSION | Prime (fase 3), FURIOUS | `fi/ff_start` | `furious_fission` | 3 ENDER FISSION seguidas; la 3.a con cubo de 60x60x60, 10 s y 10 golden spears |
| 27 | UGLY IMPACT | Prime (fase 3) | `ui/start` | `ugly_impact` | 3 veces: area de radio 10 en un jugador y 2 s despues 2 espadas se cruzan en X con onda (Java UglyBlades) |
| 28 | METEOR BURST | Prime (fase 3) | `mb/start` | `meteor_burst` | 6 cargas de fuego magico orbitan al dragon 2 s y luego salen hacia los jugadores |
| 29 | RAIN AMETHYST | Prime (fase 3) | `ra/start` | `rain_amethyst` | 3 racimos de amatista (1 al jugador mas cercano, 2 al azar); el que acierta crea un shulker |
| 30 | FURIOUS BLAST | Prime (fase 3), FURIOUS | `fbl/start` | `furious_blast` | BLAST con suelo de obsidiana agrietada que quema y minas en cada impacto |
| 31 | SOUL DRILL | Prime (fase 3) | `sd/start` | `soul_drill` | dispara una esfera al suelo y alli se forma un taladro de almas |
| 32 | FURIOUS DRILL | Prime (fase 3), FURIOUS | `fdr/start` | `furious_drill` | SOUL DRILL con grietas al doble (reusa sd/) |
| 33 | OBSIDIAN DISK | Prime (fase 3) | `osl/start` | `obsidian_disk` | disco de obsidiana giratorio de 7 bloques a ras de suelo que sigue solo |
| 34 | FURIOUS DISK | Prime (fase 3), FURIOUS | `fdk/start` | `furious_disk` | 3 discos que bajan al suelo, van a las puntas de un triangulo y estallan en bloques de magma |
| 35 | EYE DASH | Prime (fase 3) | `edh/start` | `eye_dash` | ojo de ender con rueda de engranaje que carga y recorre el suelo, explota y se parte |
| 36 | FURIOUS EYE DASH | Prime (fase 3), FURIOUS | `edh/fstart` | `furious_eye_dash` | EYE DASH con obsidiana llorosa, rastro de magma y 3 choques (creeper, creeper cargado, volcan) |
| 37 | ENDERBITE | Prime (fase 3) | `ebt/start` | `enderbite` | ruge, embiste al jugador mas cercano, lo agarra con la boca, lo muerde 3 veces y lo suelta (Java EnderBite) |
| - | SUPER DIVE | Prime (fase 3) | `sdv/start` | `super_dive` | carga y dive de TRU.E; al impactar, onda vertical y horizontal y 3 beacons hacia el jugador (tambien lo lanza DragonBrain) |
| - | DEATHSTRIKE | Prime (fase 3) al 66 % y 33 % | `ds/pre` | `deathstrike` | 2 laseres dibujan figuras simetricas en el suelo (Java DeathRoutes); el dragon es invulnerable mientras |
| - | FURIOUS HYPERCHARGE | Prime (fase 3), FURIOUS | `hc/start` | `furious_hypercharge` | enderman mutante; si no muere en 60 s, cadena de 5 ENDER GRID, 8 ataques, FURIOUS FISSION y dive final |
| - | OMNI-TRIDENT / CORONA SHOTGUN | Prime (fase 3) | `omt/start` | `omnitrident` | cada vez que acaba su enfriamiento (aunque haga otro ataque): corona giratoria de tridentes que se lanzan, o (50 %) CORONA SHOTGUN |
| - | GOLDEN SPEAR | Prime (fase 3) | `gsp/atk_start` | `golden_spear` | 5 oleadas (cada 30 ticks) de lanzas doradas sobre cada jugador |
| - | DODGE | Prime (fase 3) | `dg/go` | `dodge` | esquiva rapida con onda sonica (DragonBrain.dodgeFx) |

## Chaos Prison (fase 1)

| id | Nombre | Fase | Entrada | Forzar | Que hace |
|---|---|---|---|---|---|
| a1 | WITHER STREAM | Chaos Prison (fase 1) | `f1/a1` | `cp/a1` | chorro de calaveras wither al jugador; cada 10, escopeta de 5 |
| a2 | SHULKER VOLLEY | Chaos Prison (fase 1) | `f1/a2` | `cp/a2` | 12 balas de shulker rectas hacia el jugador, una cada 4 ticks |
| a3 | BLIND SHOT | Chaos Prison (fase 1) | `f1/a3` | `cp/a3` | bola de fuego ultra de TRU.E hacia el jugador mas cercano |
| a4 | TRU.E LASER | Chaos Prison (fase 1) | `f1/a4` | `cp/a4` | el laser de TRU.E (bosstime 2001; vfx.client.TeLaser) |
| a5 | WIND BARRAGE | Chaos Prison (fase 1) | `f1/a5` | `cp/a5` | cargas de viento hacia el jugador mas lejano |
| a6 | LANDMINES | Chaos Prison (fase 1) | `f1/a6` | `cp/a6` | vuelve a poner las minas en 8 puntos fijos alrededor del centro |
| a7 | DOUBLE TRU.E LASER | Chaos Prison (fase 1) | `f1/a7` | `cp/a7` | dos laseres de TRU.E seguidos |
| a8 | THUNDER MARK | Chaos Prison (fase 1) | `f1/a8` | `cp/a8` | 4 marcas de rayo sobre cada jugador, cada 1 s |
| a9 | SONIC BOOM x3 | Chaos Prison (fase 1) | `f1/a9` | `cp/a9` | 3 sonic booms: 2 s siguiendo, 1 s fijo y dispara |
| a10 | SONIC BOOM x5 | Chaos Prison (fase 1) | `f1/a10` | `cp/a10` | 5 sonic booms a puntos cerca del jugador mas lejano |
| a11 | TOWER BEACONS | Chaos Prison (fase 1) | `f1/a11` | `cp/a11` | las torres marcan al dragon 5 s y el dragon lanza 5 rafagas de 5 beacons |
| a12 | CREEPER MARK | Chaos Prison (fase 1) | `f1/a12` | `cp/a12` | 3 veces marca al jugador mas lejano y deja un creeper inmovil |
| a13 | HYPERCHARGE (CP) | Chaos Prison (fase 1) | `f1/a13` | `cp/a13` | ghast inmovil 12 s sobre el dragon; si no muere, 3 laseres de TRU.E, calaveras y escopeta |
| a14 | WITHER BURST | Chaos Prison (fase 1) | `f1/a14` | `wither_burst_dragon` | 5 rafagas de 5 calaveras wither en abanico |
| a15 | FIRE BARRAGE | Chaos Prison (fase 1) | `f1/a15` | `fire_barrage_dragon` | 10 cargas igneas, una cada 0,3 s |
| a16 | FANG LINES | Chaos Prison (fase 1) | `f1/a16` | `fang_lines_dragon` | 5 lineas de colmillos de evoker hacia el jugador mas lejano |
| a17 | FANG CROSS | Chaos Prison (fase 1) | `f1/a17` | `fang_cross_dragon` | un + de colmillos sobre el jugador que se cierra hacia el centro |
| a19 | ARROW RAIN | Chaos Prison (fase 1) | `f1/a19` | `arrow_rain_dragon` | marca 6 puntos y cae una lluvia de flechas en cada uno |
| a20 | SHULKERS | Chaos Prison (fase 1) | `cpn/a20` | `cp/a20` | 6 balas de shulker teledirigidas en anillo |
| a21 | ARROW STORM | Chaos Prison (fase 1) | `cpn/a21` | `cp/a21` | 20 flechas Poder 5 al jugador mas cercano, una por tick |
| a22 | GROUND SWORDS | Chaos Prison (fase 1) | `cpn/a22` | `cp/a22` | 20 veces se marca el suelo bajo cada jugador y 1 s despues sale una espada |
| a23 | SWEEP LASER | Chaos Prison (fase 1) | `cpn/a23` | `cp/a23` | laser grueso que barre 140 grados pasando por el jugador (CpLasers dlaser) |
| a25 | BABY JOCKEY | Chaos Prison (fase 1) | `cpn/a25` | `cp/a25` | zombie bebe con creeper cargado que explota a los 10 s |
| a26 | SLAM | Chaos Prison (fase 1) | `cpn/a26` | `cp/a26` | 3 ondas que salen del suelo bajo la jaula; se esquivan saltando (Java PrisonAttacks) |
| a27 | METEORS | Chaos Prison (fase 1) | `cpn/a27` | `cp/a27` | 16 meteoritos con marca en el suelo, la mitad sobre jugadores (Java PrisonAttacks) |
| a28 | END RODS | Chaos Prison (fase 1) | `cpn/a28` | `cp/a28` | 3 anillos de varas del End que brotan del suelo hacia fuera (Java PrisonAttacks) |
| a29 | SERVANTS | Chaos Prison (fase 1) | `cpn/a29` | `cp/a29` | 3 sirvientes de un tipo al azar junto a cada jugador (max 3) (Java PrisonAttacks) |
| a30 | BOUNCE | Chaos Prison (fase 1) | `cpn/a30` | `cp/a30` | 3 pulsos; quien esta en el suelo sale despedido hacia arriba (Java PrisonAttacks) |
| a31 | SONIC BOOM | Chaos Prison (fase 1) | `cpn/a31` | `cp/a31` | 3 rayos sonicos a jugadores en el suelo (Java PrisonAttacks) |
| a32 | IGLOO | Chaos Prison (fase 1) | `cpn/a32` | `cp/a32` | cupula de hielo sobre hasta 3 jugadores; al romperse congela a quien siga dentro (Java PrisonAttacks) |
| a33 | SPELL | Chaos Prison (fase 1) | `cpn/a33` | `cp/a33` | al azar: colmillos que se cierran, levitacion o 3 vex por jugador (Java PrisonAttacks) |
| a34 | LASER | Chaos Prison (fase 1) | `cpn/a34` | `cp/a34` | 2 haces opuestos que barren el suelo dando una vuelta entera (Java PrisonAttacks) |
| a35 | FIREBALLS | Chaos Prison (fase 1) | `cpn/a35` | `cp/a35` | 10 bolas de fuego que estallan al chocar (Java PrisonAttacks) |
| a36 | THUNDER | Chaos Prison (fase 1) | `cpn/a36` | `cp/a36` | 3 tandas de rayos con marca previa (Java PrisonAttacks) |
| a37 | MISSILES | Chaos Prison (fase 1) | `cpn/a37` | `cp/a37` | 6 cohetes que suben y caen sobre marcas en el suelo (Java PrisonAttacks) |
| a38 | AMETHYSTS | Chaos Prison (fase 1) | `cpn/a38` | `cp/a38` | 3 rafagas de amatistas que persiguen un poco a los jugadores (Java PrisonAttacks) |
| a39 | LASERS + WAVE | Chaos Prison (fase 1) | `cpn/a39` | `cp/a39` | un laser por jugador (max 5) que lo persigue y al final una onda desde la jaula (Java PrisonAttacks) |

## Torres

| id | Nombre | Fase | Entrada | Forzar | Que hace |
|---|---|---|---|---|---|
| t1 | TOWER SONIC | Torres (Chaos Prison y Prime) | `f1/t1` | `cp/t1` | marca que sigue al jugador por el suelo y sonic boom desde la torre |
| t2 | TOWER SKULLS | Torres (Chaos Prison y Prime) | `f1/t2` | `cp/t2` | calaveras wither hacia el jugador mas lejano |
| t3 | TOWER EYES | Torres (Chaos Prison y Prime) | `f1/t3` | `cp/t3` | ojos lanzados al jugador; al acabar, escopeta de 5 calaveras |
| t4 | OBSIDIAN RING | Torres (Chaos Prison y Prime) | `f1/t4` | `cp/t4` | anillo de muros de obsidiana durante 10 s |
| t7 | TOWER SONIC x2 | Torres (Chaos Prison y Prime) | `f1/t7` | `cp/t7` | dos sonic booms seguidos como t1 |
| t8 | FANG WAVE | Torres (Chaos Prison y Prime) | `f1/t8` | `cp/t8` | ola de colmillos que viaja de la torre al jugador |
| t10 | TOWER LASER (apagado) | Torres (Chaos Prison y Prime) | `f1/t10` | `cp/t10` | laser del DKE; desactivado, acaba al momento |
| t12 | ANTIGRAVITY | Torres (Chaos Prison y Prime) | `f1/t12` | `cp/t12` | columna de levitacion de 9x9 durante 4 s |
| t13 | PORTAL | Torres (Chaos Prison y Prime) | `f1/t13` | `cp/t13` | teletransporta hasta 3 jugadores junto a otro cristal |
| t14 | FIERY | Torres (Chaos Prison y Prime) | `f1/t14` | `cp/t14` | aura de fuego (3 de dano, radio 3,5) durante 4 s |
| t15 | SCULK VERTICAL | Torres (Chaos Prison y Prime) | `f1/t15` | `cp/t15` | 5 circulos en el suelo y laseres hacia arriba con ondas del warden |
| t16 | SONIC FAN | Torres (Chaos Prison y Prime) | `f1/t16` | `cp/t16` | abanico vertical de 7 sonic booms |
| t17 | SCULK VERTICAL x5 | Set of Fools (fase 0) | `f1/t17` | `cp/t17` | 5 ciclos de SCULK VERTICAL con marca que salta |
| t19 | WIND MINES | Torres (Chaos Prison y Prime) | `f1/t19` | `cp/t19` | 5 minas alrededor del jugador que estallan en cargas de viento |
| t20 | PILLAGERS | Torres (Chaos Prison y Prime) | `f1/t20` | `cp/t20` | 2 saqueadores inmoviles con ballesta multishot |
| t21 | BEACON SHOT | Torres (Chaos Prison y Prime) | `f1/t21` | `cp/t21` | un beacon desde la base de la torre al jugador mas lejano |
| t22 | WITHER SKELETONS | Torres (Chaos Prison y Prime) | `f1/t22` | `cp/t22` | 2 esqueletos wither que desaparecen a los 30 s |
| t23 | ARROW SHOTGUN | Torres (Chaos Prison y Prime) | `f1/t23` | `cp/t23` | 5 escopetas de 10 flechas al jugador mas cercano |
| t24 | WITHER BURST (torre) | Torres (Chaos Prison y Prime) | `f1/t24` | `wither_burst_tower` | 5 rafagas de 5 calaveras en abanico |
| t25 | FIRE BARRAGE (torre) | Torres (Chaos Prison y Prime) | `f1/t25` | `fire_barrage_tower` | 10 cargas igneas, una cada 0,3 s |
| t26 | FANG LINES (torre) | Torres (Chaos Prison y Prime) | `f1/t26` | `fang_lines_tower` | 5 lineas de colmillos seguidas |
| t27 | FANG CROSS (torre) | Torres (Chaos Prison y Prime) | `f1/t27` | `fang_cross_tower` | un + de colmillos que se cierra |
| t29 | ARROW RAIN (torre) | Torres (Chaos Prison y Prime) | `f1/t29` | `arrow_rain_tower` | 6 puntos marcados y lluvia de flechas |
| t30 | BOW TOWER | Torres (Chaos Prison y Prime) | `f1/t30` | `bow_tower` | arco que dispara 10 flechas Poder 5 y Empuje 2 |
| t31 | CRYSTAL LASER | Torres (Chaos Prison y Prime) | `f1/t31` | `cp/t31` | cristal extra sobre la torre que dispara el laser de TRU.E |

## Ataques hechos en Java

| id | Nombre | Fase | Gancho | Forzar | Que hace |
|---|---|---|---|---|---|
| 18 | BILINEAR BOUNCING | Prime (fase 3) | `dpbhook bouncing bi` | `bilinear_bouncing` | bolas que rebotan en una matriz de paredes (ai.dragon.Bouncing) |
| 19 | TRILINEAR BOUNCING | Prime (fase 3) | `dpbhook bouncing tri` | `trilinear_bouncing` | como BILINEAR con techo (ai.dragon.Bouncing) |
| - | THE FINAL ROAR | The Final Roar (fase 4) | `dpbhook roar` | `-` | pilar de luz, meteoritos y grietas; solo muere con un golpe cuerpo a cuerpo (ai.dragon.FinalRoar) |
| - | COFRE: EYE DASH | Set of Fools (fase 0) | `dpbhook chest eye` | `-` | eye dash del cofre, oleada 1 (island.RaidChest/ChestAttacks) |
| - | COFRE: SWORDS | Set of Fools (fase 0) | `dpbhook chest swords` | `-` | 5 espadas, oleada 2 (island.RaidChest/ChestAttacks) |
| - | COFRE: CHEST BEAM | Set of Fools (fase 0) | `dpbhook chest laser` | `-` | laser verde, oleada 3 (island.RaidChest/ChestAttacks) |
| - | COFRE: TORNADO | Set of Fools (fase 0) | `dpbhook chest tornado` | `-` | tornado, oleada 4 (island.RaidChest/ChestAttacks) |
| - | COFRE: RANDOM RAIN | Set of Fools (fase 0) | `dpbhook chest rain` | `-` | lluvia de objetos, oleada 5 (island.RaidChest/ChestAttacks) |
| - | COFRE: BUMERANXE | Set of Fools (fase 0) | `dpbhook chest axe` | `-` | 3 hachas bumeran, oleada 6 (island.RaidChest/ChestAttacks) |
| - | COFRE: LITTLE SUPPORT | Set of Fools (fase 0) | `dpbhook chest support` | `-` | aura de apoyo a los mobs, oleada 7 (island.RaidChest/ChestAttacks) |
| - | COFRE: SPIKES | Set of Fools (fase 0) | `dpbhook chest spikes` | `-` | pinchos (island.RaidChest/ChestAttacks) |
