package net.ice.restoredsss.event;

import net.ice.restoredsss.RestoredSSS;
import net.ice.restoredsss.screen.SuperSecretSettingsScreen;
import net.minecraft.client.Minecraft;
import net.neoforged.bus.api.SubscribeEvent;
import net.neoforged.fml.common.EventBusSubscriber;
import net.neoforged.neoforge.client.event.ClientTickEvent;

@EventBusSubscriber(modid = RestoredSSS.MODID)
public class RenderEvent {

    @SubscribeEvent
    public static void onRender(ClientTickEvent.Post event) {
        if(Minecraft.getInstance().gameRenderer.currentPostEffect() == null && SuperSecretSettingsScreen.shaderLocation != null) {
            Minecraft.getInstance().gameRenderer.setPostEffect(SuperSecretSettingsScreen.shaderLocation);
        }


    }

}
