package dpb.vfx.client;

import com.mojang.blaze3d.vertex.PoseStack;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.MultiBufferSource;
import net.minecraft.client.renderer.texture.OverlayTexture;
import net.minecraft.world.item.ItemDisplayContext;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.phys.Vec3;
import org.joml.Matrix3f;
import org.joml.Matrix4f;
import org.joml.Quaternionf;
import org.joml.Vector3f;

/**
 * DPB mod 1.0.21: objetos de Minecraft dibujados como en la mano: sprite 2D con 1 pixel de grosor y a plena luz (el ojo de
 * ender del EYE SPIN DASH y la espada de oro de los SPIKES del cofre). Lo usan EyeWheel y ChestFx.
 * Forzar: /dpbhook chest eye|spikes
 */
final class ItemSprite {
    private ItemSprite() {}

    static final ItemStack EYE = new ItemStack(Items.ENDER_EYE), SWORD = new ItemStack(Items.GOLDEN_SWORD);

    /** Dibuja st en c (relativo a la camara), girado con rot y de size bloques de lado. */
    static void draw(MultiBufferSource bs, Matrix4f m, Vec3 c, Quaternionf rot, float size, ItemStack st) {
        Minecraft mc = Minecraft.getInstance();
        if (mc.level == null) return;
        PoseStack ps = new PoseStack();
        ps.last().pose().set(m);
        ps.translate(c.x, c.y, c.z);
        ps.mulPose(rot);
        ps.scale(size, size, size);
        mc.getItemRenderer().renderStatic(st, ItemDisplayContext.NONE, 0xF000F0, OverlayTexture.NO_OVERLAY, ps, bs, mc.level, 0);
    }

    /** Mirando a la camara (como un objeto lanzado). */
    static void billboard(MultiBufferSource bs, Matrix4f m, Vec3 c, float size, float roll, ItemStack st) {
        Quaternionf q = new Quaternionf(Minecraft.getInstance().gameRenderer.getMainCamera().rotation()).rotateY((float) Math.PI).rotateZ(roll);
        draw(bs, m, c, q, size, st);
    }

    /** Espada (su punta va en diagonal arriba-derecha en la textura) con la punta hacia dir y la cara lo mas de frente posible a la camara. */
    static Quaternionf along(Vec3 dir, Vec3 toCam) {
        Vector3f t = dir.toVector3f().normalize(), v = toCam.toVector3f();
        Vector3f n = v.sub(new Vector3f(t).mul(v.dot(t)));
        if (n.lengthSquared() < 1e-6f) n = Math.abs(t.y) < 0.9f ? new Vector3f(0, 1, 0).cross(t) : new Vector3f(1, 0, 0).cross(t);
        n.normalize();
        Vector3f s = new Vector3f(n).cross(t);
        float k = (float) (1 / Math.sqrt(2));
        Matrix3f world = new Matrix3f(s, t, n), local = new Matrix3f(new Vector3f(-k, k, 0), new Vector3f(k, k, 0), new Vector3f(0, 0, 1));
        return new Quaternionf().setFromNormalized(world.mul(local.transpose()));
    }
}
