package dpb.vfx;

import dpb.core.Dpb;
import net.minecraft.network.FriendlyByteBuf;
import net.minecraft.network.RegistryFriendlyByteBuf;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;

/**
 * Un efecto visual que el servidor manda a los clientes.
 * kind: 1 estela en entidad, 2 quitar estela, 3 rayo, 4 destello, 5 anillo, 6 humo, 7 chispas, 8 explosion (combo), 9 sprite (textura propia animada), 10 casquillos (rebotan en los bloques), 11 impacto 3D (2.4.0), 12 fogonazo 3D, 13 cometa en entidad, 14 explosion en ondas (2.5.0), 20 muro de llamas en anillo, 21 rayos de luz saliendo de una entidad, 22 temblor de camara, 23 espiral de pilares de The Final Roar, 24 musica del jardin (size 1 suena, 0 se funde), 25 zona de impacto en el suelo (size radio o medio ancho X, size2 medio ancho Z), 26 marco brillante de una caja o un plano (x,y,z a x2,y2,z2), 27 cuadricula de Ender Grid que cae, 28 camara cinematografica (ent = a quien enfocar, life = ticks), 29 jaula de la Chaos Prison pegada a una entidad; 1.0.2: 28 con count 1 = camara que sigue a la entidad (life enfoque, size vuelta, size2 distancia, speed bajada) y count 2 = vuelve ya; 38 figura de la invocacion (tex nombre, size escala, count 1 = silueta rellena), 39 ojo de fuego, 40 onda expansiva (y2 = suelo); SHAKE: count 0 se apaga, 1 crece, 2 terremoto lento (DPB 1.0)
 */
public record VfxPayload(int kind, int ent, double x, double y, double z, double x2, double y2, double z2,
                         int color, float size, int life, int count, float speed, float size2, String tex) implements CustomPacketPayload {
    public static final Type<VfxPayload> TYPE = new Type<>(ResourceLocation.fromNamespaceAndPath(Dpb.VFX_NAMESPACE, "vfx"));
    public static final StreamCodec<RegistryFriendlyByteBuf, VfxPayload> CODEC = StreamCodec.ofMember(VfxPayload::write, VfxPayload::read);

    public static final int TRAIL = 1, UNTRAIL = 2, BEAM = 3, FLASH = 4, RING = 5, SMOKE = 6, SPARKS = 7, BURST = 8, SPRITE = 9, SHELLS = 10, IMPACT = 11, MUZZLE = 12, COMET = 13, BLASTWAVE = 14, SNOW = 15, AURA = 16, SONIC = 17, SONICBURST = 18, SNOWFALL = 19, FIRERING = 20, DEATHRAYS = 21, SHAKE = 22, SPIRAL = 23, GARDEN_MUSIC = 24, ZONE = 25, FRAME = 26, GRID = 27, CINEMA = 28, CAGE = 29, MUSIC_FADE = 30, BOLT = 31, SPIN = 32, LIGHTBEAM = 34, DRAGONAURA = 35, LASER = 36, SIGIL = 37, FIGURE = 38, EYE = 39, SHOCKWAVE = 40, FIRETRAIL = 41, GROUNDRING = 42, FOG = 43, DEATHCINE = 44, PILLAR = 45, DIVEWAVE = 46, VFIG = 47, PSHOT = 48, PHIT = 49, DRAIN = 50, BLACKHOLE = 51, DSLINE = 52, DSKANJI = 53, RAIDFX = 54, BATTLEFX = 55, PUFF = 56, LINES = 57, CINESKIP = 58, TOWERFX = 59, BOUNCING = 60, ORBFX = 61, CPDEATH = 62;   // DPB mod 1.0.44: 62 = muerte vanilla de Chaos Prison (vfx.client.CpDeath). DPB mod 1.0.42: 61 = orbes (vfx.Orbs, vfx.client.OrbFx). DPB mod 1.0.35: 59 = torres (count = efecto, island.TowerFx)
        // DPB mod 1.0.36: 60 = BILINEAR/TRILINEAR BOUNCING (count = evento, ai.dragon.Bouncing -> vfx.client.BouncingFx)
        // DPB mod 1.0.28: 57 = AttackLines (count = tipo); 58 = salto de cinematicas (count = estado)
      // DPB mod 1.0.23: 56 = puff (count = estilo)   // 1.0.15: 55 = BattleFx (count = efecto)
    //   // 1.0.2h: 44-46; 1.0.3: 47; 1.0.5: 48-50; 1.0.6: 51 (count = edad), 52-53 DEATHSTRIKE; 1.0.12: 54 aparicion de la raid (count 0 chispa, 1 rayo, 2 impacto; 1.0.13: 3 cofre, ent y life = estado, RaidChest)

    private static VfxPayload read(FriendlyByteBuf b) {
        return new VfxPayload(b.readByte(), b.readVarInt(), b.readDouble(), b.readDouble(), b.readDouble(),
                b.readDouble(), b.readDouble(), b.readDouble(), b.readInt(), b.readFloat(), b.readVarInt(), b.readVarInt(), b.readFloat(), b.readFloat(), b.readUtf(64));
    }

    private void write(FriendlyByteBuf b) {
        b.writeByte(kind); b.writeVarInt(ent);
        b.writeDouble(x); b.writeDouble(y); b.writeDouble(z);
        b.writeDouble(x2); b.writeDouble(y2); b.writeDouble(z2);
        b.writeInt(color); b.writeFloat(size); b.writeVarInt(life); b.writeVarInt(count); b.writeFloat(speed); b.writeFloat(size2); b.writeUtf(tex == null ? "" : tex, 64);
    }

    /** atajo sin sprite */
    public VfxPayload(int kind, int ent, double x, double y, double z, double x2, double y2, double z2, int color, float size, int life, int count, float speed) {
        this(kind, ent, x, y, z, x2, y2, z2, color, size, life, count, speed, 0f, "");
    }

    @Override
    public Type<? extends CustomPacketPayload> type() { return TYPE; }
}
