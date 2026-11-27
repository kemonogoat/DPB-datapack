#!/usr/bin/env python3
"""Unifica los resourcepacks DKE (efectos_modelos + musica x2) en "DragonPrimeBattle Resources".

Uso:
  python3 -I tools/build_resourcepack.py <out_dir> <map_json> <pack1.zip> [pack2.zip ...]

- Las IDs de sonido (dke:music.*, dke:cr.*, ...) NO cambian: el datapack sigue funcionando igual.
- Cambian las RUTAS de los archivos (.ogg, modelos, texturas), agrupadas por fase / ataque.
- Escribe <map_json> con todo el mapeo viejo -> nuevo (para reaplicarlo a otra version).
Si una version nueva trae archivos que no estan en las reglas, se copian tal cual a su ruta
original y salen en el mapa como "sin_regla" (asi nunca se pierde nada).
"""
import json, os, re, shutil, struct, sys, zipfile, zlib, hashlib

PACK_NAME = "DragonPrimeBattle Resources"
PACK_FORMAT = 34  # 1.21 - 1.21.1

# ---------------------------------------------------------------- reglas de musica
# (regex sobre el nombre viejo dentro de assets/dke/sounds/music/, plantilla nueva sin .ogg)
MUSIC_RULES = [
    (r"ascent",            "music/00_antes_de_la_pelea/ascent_loop",              "Ambiente del End antes de la pelea (bucle 909 t)"),
    (r"ascent_in",         "music/00_antes_de_la_pelea/ascent_fade_in",           "Ambiente con fade-in (vuelve tras el final)"),
    (r"p1_pre",            "music/01_set_of_fools/sof_theme_loop",                "Fase 0 Set of Fools: tema en bucle (2585 t)"),
    (r"pf_(\d+)",          "music/01_set_of_fools/fade_out/sof_theme_fade_{0:02d}", "Fase 0: tramo N (2 s) del tema con fade-out de 3 s"),
    (r"raid_intro",        "music/01_set_of_fools/raid/raid_intro",               "Raid: intro de oleadas 4 y 6 (160 t)"),
    (r"raid_theme_45",     "music/01_set_of_fools/raid/raid_theme_waves_4_5",     "Raid: tema oleadas 4-5 (4480 t)"),
    (r"raid_theme_final",  "music/01_set_of_fools/raid/raid_theme_waves_6_7",     "Raid: tema final oleadas 6-7 (5120 t)"),
    (r"raid_end",          "music/01_set_of_fools/raid/raid_outro",               "Raid: final (280 t)"),
    (r"rf_(\d+)",          "music/01_set_of_fools/raid/fade_out/raid_theme_fade_{0:03d}", "Raid: tramo N (2 s) del tema 4-5 con fade-out"),
    (r"cp_intro",          "music/02_chaos_prison/cp_sting",                      "Fase 1 Chaos Prison: golpe de entrada (1,09 s)"),
    (r"chaos_prison",      "music/02_chaos_prison/cp_theme_loop",                 "Fase 1: tema en bucle (2742 t)"),
    (r"cp_break_intro",    "music/02_chaos_prison/cp_break_intro",                "Fase 1: intro al liberarse el dragon (71 t)"),
    (r"cp_break",          "music/02_chaos_prison/cp_break_loop",                 "Fase 1: dragon libre, bucle (3481 t)"),
    (r"inter",             "music/03_interludio/intermission",                    "Interludio tras la fase 1 (1727 t)"),
    (r"final_intro",       "music/04_ender_dragon_prime/prime_intro",             "Fase 2/3 Prime: intro del dialogo (427 t)"),
    (r"final_loop",        "music/04_ender_dragon_prime/prime_theme_loop",        "Prime / The Final Roar: tema en bucle (4053 t)"),
    (r"ff_(\d+)",          "music/04_ender_dragon_prime/fade_out/prime_theme_fade_{0:03d}", "Prime: tramo N (2 s) del tema con fade-out"),
    (r"cb_intro",          "music/05_chimera_blaze/cb_intro",                     "Chimera Blaze: intro (21,3 s)"),
    (r"cb_theme",          "music/05_chimera_blaze/cb_theme_loop",                "Chimera Blaze: tema (2482 t)"),
]
# efectos: solo se agrupan bajo sfx/ (se conserva la subruta)
SFX_PREFIXES = ["attacks/", "fx/", "omt/", "soul/"]

# ---------------------------------------------------------------- reglas de modelos/texturas
# namespace:item/nombre viejo -> dke:item/<grupo>/<nombre>
MODEL_GROUPS = {
    "dke_ebl:item/ebl_axe":           "dke:item/ender_blade/ebl_axe",
    "dke_ebl:item/ebl_sword":         "dke:item/ender_blade/ebl_sword",
    "dke_ebl:item/galaxy":            "dke:item/ender_blade/galaxy",
    "dke_ebl:item/omt_trident":       "dke:item/omt/omt_trident",
    "dke_rayo:item/beacon_ray":       "dke:item/rayos/beacon_ray",
    "dke_rayo:item/beacon_ray_2":     "dke:item/rayos/beacon_ray_2",
    "dke_rayo:item/beacon_ray_3":     "dke:item/rayos/beacon_ray_3",
    "dke_rayo:item/beacon_white":     "dke:item/rayos/beacon_white",
    "dke_rayo:item/beacon_black":     "dke:item/rayos/beacon_black",
    "dke_rayo:item/beacon_ray_halo":  "dke:item/rayos/beacon_ray_halo",
    "dke_rayo:item/beacon_ray_halo_2":"dke:item/rayos/beacon_ray_halo_2",
    "dke_rayo:item/beacon_ray_halo_3":"dke:item/rayos/beacon_ray_halo_3",
    "dke_rayo:item/beacon_white_halo":"dke:item/rayos/beacon_white_halo",
    "dke_rayo:item/beacon_black_halo":"dke:item/rayos/beacon_black_halo",
    "dke_wings:item/wing_a":          "dke:item/chimera_blaze/wing_a",
    "dke_wings:item/wing_b":          "dke:item/chimera_blaze/wing_b",
    "dke_wings:item/wing":            "dke:item/chimera_blaze/wing",
    "ender_attacks:item/trilinear_wall":    "dke:item/ender_attacks/trilinear_wall",
    "ender_attacks:item/trilinear_ceiling": "dke:item/ender_attacks/trilinear_ceiling",
}
# modelos/texturas eliminados (sin uso) y overrides que se quitan con ellos
REMOVED = {
    "ender_attacks:item/bilinear_plane": "SIN USO (el bilinear ya no tiene pared; custom_model_data 4210103 de paper no lo usa el datapack)",
}
# texturas de color plano que se reducen a 16x16 (mismo color; el modelo las estira igual)
SHRINK_FLAT = {"dke:item/ender_attacks/trilinear_wall", "dke:item/ender_attacks/trilinear_ceiling"}

# rutas de texto sueltas que se fusionan
CREDITS = ("CREDITOS.txt",)


def png_flat_color(data):
    """Devuelve el unico color RGBA si la PNG es de un solo color, si no None."""
    i = 8; idat = b""
    while i < len(data):
        l, = struct.unpack(">I", data[i:i+4]); t = data[i+4:i+8]; c = data[i+8:i+8+l]
        if t == b"IHDR": w, h, bd, ct = struct.unpack(">IIBB", c[:10])
        if t == b"IDAT": idat += c
        i += 12 + l
    if not (ct == 6 and bd == 8): return None
    raw = zlib.decompress(idat); stride = w * 4; prev = bytearray(stride); col = None
    for y in range(h):
        ft = raw[y*(stride+1)]; line = bytearray(raw[y*(stride+1)+1:(y+1)*(stride+1)])
        for x in range(stride):
            a = line[x-4] if x >= 4 else 0; b = prev[x]; cc = prev[x-4] if x >= 4 else 0
            if ft == 1: line[x] = (line[x]+a) & 255
            elif ft == 2: line[x] = (line[x]+b) & 255
            elif ft == 3: line[x] = (line[x]+(a+b)//2) & 255
            elif ft == 4:
                p = a+b-cc; pa, pb, pc = abs(p-a), abs(p-b), abs(p-cc)
                line[x] = (line[x]+(a if pa <= pb and pa <= pc else b if pb <= pc else cc)) & 255
        for x in range(0, stride, 4):
            px = bytes(line[x:x+4])
            if col is None: col = px
            elif px != col: return None
        prev = line
    return col


def png_solid(rgba, size=16):
    def chunk(t, d): return struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t+d) & 0xffffffff)
    raw = b"".join(b"\x00" + rgba*size for _ in range(size))
    return b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", size, size, 8, 6, 0, 0, 0)) + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b"")


def rl_to_path(rl, kind):  # "ns:item/x" -> assets/ns/<kind>/item/x.(json|png)
    ns, p = rl.split(":", 1)
    return f"assets/{ns}/{kind}/{p}." + ("json" if kind == "models" else "png")


def main():
    out, map_json, packs = sys.argv[1], sys.argv[2], sys.argv[3:]
    if os.path.exists(out): shutil.rmtree(out)
    os.makedirs(out)
    files = {}   # ruta vieja -> (bytes, pack)
    for z in packs:
        with zipfile.ZipFile(z) as zf:
            for n in zf.namelist():
                if n.endswith("/"): continue
                files.setdefault(n, []).append((zf.read(n), os.path.basename(z)))

    M = {"pack": PACK_NAME, "pack_format": PACK_FORMAT, "origen": [os.path.basename(p) for p in packs],
         "sonidos_archivos": [], "eventos": {}, "modelos_texturas": [], "overrides_cmd": [],
         "eliminados": [], "reducidos": [], "fusionados": [], "sin_cambio": [], "sin_regla": []}
    written = {}

    def put(path, data):
        written[path] = data

    sound_file_map = {}  # "dke:music/p1_pre" -> "dke:music/01_set_of_fools/..."
    sounds_json = {}
    for path, lst in sorted(files.items()):
        data, pk = lst[0]
        # ---- sonidos .ogg de dke
        m = re.match(r"assets/dke/sounds/(.+)\.ogg$", path)
        if m:
            rel = m.group(1); new = None; desc = ""
            if rel.startswith("music/"):
                name = rel[len("music/"):]
                for rx, tpl, d in MUSIC_RULES:
                    mm = re.fullmatch(rx, name)
                    if mm:
                        new = tpl.format(*[int(g) for g in mm.groups()]); desc = d; break
            else:
                for pre in SFX_PREFIXES:
                    if rel.startswith(pre): new = "sfx/" + rel; desc = "efecto de sonido"; break
            if new is None:
                new = rel; M["sin_regla"].append(path)
            put(f"assets/dke/sounds/{new}.ogg", data)
            sound_file_map[f"dke:{rel}"] = f"dke:{new}"
            M["sonidos_archivos"].append({"viejo": path, "nuevo": f"assets/dke/sounds/{new}.ogg", "pack_origen": pk, "que_es": desc})
            continue
        if path == "assets/dke/sounds.json":
            for data_i, pk_i in lst:
                for ev, v in json.loads(data_i).items():
                    if ev in sounds_json and sounds_json[ev] != v:
                        M["fusionados"].append(f"evento {ev} definido en varios packs: gana el primero")
                        continue
                    sounds_json.setdefault(ev, v)
                    M["eventos"].setdefault(ev, {"pack_origen": pk_i})
            continue
        # ---- modelos/texturas en namespaces viejos
        m = re.match(r"assets/([a-z_]+)/(models|textures)/(item/.+)\.(json|png)$", path)
        if m and m.group(1) in ("dke_ebl", "dke_rayo", "dke_wings", "ender_attacks"):
            rl = f"{m.group(1)}:{m.group(3)}"; kind = m.group(2)
            if rl in REMOVED:
                M["eliminados"].append({"ruta": path, "motivo": REMOVED[rl]}); continue
            nrl = MODEL_GROUPS.get(rl)
            if nrl is None:
                put(path, data); M["sin_regla"].append(path); continue
            if kind == "models":
                j = json.loads(data)
                for k, v in list(j.get("textures", {}).items()):
                    if v in MODEL_GROUPS: j["textures"][k] = MODEL_GROUPS[v]
                    elif v in REMOVED: pass
                if "parent" in j and j["parent"] in MODEL_GROUPS: j["parent"] = MODEL_GROUPS[j["parent"]]
                data = json.dumps(j, indent=1, ensure_ascii=False).encode()
            elif nrl in SHRINK_FLAT:
                col = png_flat_color(data)
                if col:
                    w, h = struct.unpack(">II", data[16:24])
                    M["reducidos"].append({"textura": nrl, "antes": f"{w}x{h} ({len(data)//1024} KB)", "despues": "16x16", "color_rgba": list(col)})
                    data = png_solid(col)
            put(rl_to_path(nrl, kind), data)
            M["modelos_texturas"].append({"viejo": path, "nuevo": rl_to_path(nrl, kind), "id_viejo": rl, "id_nuevo": nrl})
            continue
        # ---- overrides de items vanilla: se reescriben las rutas de modelo
        if re.match(r"assets/minecraft/models/item/.+\.json$", path):
            j = json.loads(data); keep = []
            for o in j.get("overrides", []):
                mo = o.get("model")
                if mo in REMOVED:
                    M["eliminados"].append({"ruta": f"{path} override {o['predicate']}", "motivo": REMOVED[mo]}); continue
                if mo in MODEL_GROUPS:
                    M["overrides_cmd"].append({"item": path.split("/")[-1][:-5], "predicate": o["predicate"], "modelo_viejo": mo, "modelo_nuevo": MODEL_GROUPS[mo]})
                    o["model"] = MODEL_GROUPS[mo]
                keep.append(o)
            if "overrides" in j: j["overrides"] = keep
            put(path, json.dumps(j, indent=1, ensure_ascii=False).encode())
            M["sin_cambio"].append(path + " (solo rutas de modelo en overrides)")
            continue
        # ---- textos de raiz
        if path in CREDITS or path.endswith(".txt") or path == "pack.mcmeta":
            continue  # se regeneran abajo
        put(path, data); M["sin_cambio"].append(path)

    # sounds.json de dke con las rutas nuevas, ordenado por grupo
    for ev, v in sounds_json.items():
        for s in v.get("sounds", []):
            if isinstance(s, dict) and s.get("type", "file") == "file" and s["name"] in sound_file_map:
                M["eventos"][ev].setdefault("archivos", []).append({"viejo": s["name"], "nuevo": sound_file_map[s["name"]]})
                s["name"] = sound_file_map[s["name"]]
            elif isinstance(s, str) and s in sound_file_map:
                M["eventos"][ev].setdefault("archivos", []).append({"viejo": s, "nuevo": sound_file_map[s]})
                v["sounds"][v["sounds"].index(s)] = sound_file_map[s]
    def key(ev):
        f = next((s["name"] if isinstance(s, dict) else s for s in sounds_json[ev]["sounds"]), "")
        return (0 if f.startswith("dke:music/") else 1, f, ev)
    ordered = {ev: sounds_json[ev] for ev in sorted(sounds_json, key=key)}
    put("assets/dke/sounds.json", json.dumps(ordered, indent=1, ensure_ascii=False).encode())
    # comprobacion: todo archivo referenciado existe
    missing = []
    for ev, v in ordered.items():
        for s in v["sounds"]:
            nm = s["name"] if isinstance(s, dict) else s; tp = s.get("type", "file") if isinstance(s, dict) else "file"
            if tp == "file" and nm.startswith("dke:") and f"assets/dke/sounds/{nm[4:]}.ogg" not in written:
                missing.append(f"{ev} -> {nm}")
    M["faltan"] = missing

    # creditos fusionados
    seen = set(); parts = []
    for c in CREDITS:
        for data, pk in files.get(c, []):
            h = hashlib.sha1(data).hexdigest()
            if h in seen: M["fusionados"].append(f"{c} de {pk}: duplicado exacto, se omite"); continue
            seen.add(h); parts.append(f"===== {pk} =====\n" + data.decode("utf-8", "replace").strip())
    for data, pk in files.get("ENDER_ATTACKS_README.txt", []):
        parts.append(f"===== ENDER_ATTACKS_README ({pk}) =====\n" + data.decode("utf-8", "replace").strip())
    put("CREDITOS.txt", ("\n\n".join(parts) + "\n").encode())
    put("pack.mcmeta", json.dumps({"pack": {"pack_format": PACK_FORMAT,
        "description": [{"text": "DragonPrimeBattle Resources", "color": "#8E24FF", "bold": True},
                        {"text": "\nDKE: musica por fases, efectos, modelos y texturas", "color": "gray"}]}},
        indent=1, ensure_ascii=False).encode())

    for p, d in written.items():
        fp = os.path.join(out, p); os.makedirs(os.path.dirname(fp), exist_ok=True)
        with open(fp, "wb") as f: f.write(d)
    M["total_archivos"] = len(written)
    with open(map_json, "w", encoding="utf-8") as f: json.dump(M, f, indent=1, ensure_ascii=False)
    print(f"{len(written)} archivos -> {out}; faltan: {len(missing)}; sin regla: {len(M['sin_regla'])}")
    if missing: print("\n".join(missing)); sys.exit(1)


if __name__ == "__main__":
    main()
