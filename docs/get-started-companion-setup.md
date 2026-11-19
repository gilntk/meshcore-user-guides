---
id: get-started-companion-setup
type: task
description: >-
  The MeshCore app walks you through initial setup the first time it
  connects to a new radio. You choose your name on the mesh and the region
  preset for your area. Following the setup is the easiest way to get
  started.
---

# Complete the companion setup

You can skip the setup with **Skip Setup** and set the same things later
in Settings. The setup covers only a few settings, and every one of them
can be changed in Settings afterward.

<!-- STUB: link to "Configure your radio and identity" (the manual way, in
Settings) once it exists. See backlog. -->

::: prereq
- The app is connected to your radio, and it shows **Welcome to
  MeshCore**.
- You know which region preset the mesh near you uses. For most places,
  it's the preset named for your country or region.
:::

:::: steps

::: pair
1. On the **Welcome to MeshCore** screen, tap **Continue**.

![](/media/get-started/configure-welcome.png){#fig:configure-welcome alt="The Device Setup screen, titled Welcome to MeshCore, with a Skip Setup button."}
:::

::: pair
1. Enter your name, and tap **Continue**. Your name is shown publicly on
   the mesh.

![](/media/get-started/configure-name.png){#fig:configure-name alt="The name screen, with the name New User entered above the radio's public key and a note that the name is shown publicly."}
:::

::: pair
1. On the **Select Radio Settings** screen, tap the preset box. Until you
   choose a preset, it shows **Custom**.

![](/media/get-started/configure-radio.png){#fig:configure-radio alt="The Configure Radio screen, with the preset box showing Custom and a Show Advanced Settings button."}
:::

::: pair
1. Choose the preset for your country or region, such as **USA**. The
   presets are suggested by the MeshCore community and follow the radio
   regulations for each area. Each one shows its radio settings.

   If you choose the wrong preset, your radio can't hear or reach the mesh
   near you. Ask your local mesh group if you're not sure which one to use.

![](/media/get-started/configure-radio-presets.png){#fig:configure-radio-presets alt="The list of radio presets, each with a frequency and other radio settings, including USA."}
:::

::: pair
1. If the mesh near you uses a larger path hash size than the preset's,
   tap **Show Advanced Settings** and choose it under **Default Path Hash
   Size**. Otherwise, skip this step.

![](/media/get-started/configure-advanced-2-byte.png){#fig:configure-advanced-2-byte alt="The Configure Radio screen with the advanced settings shown and Default Path Hash Size set to 2-byte, max 32 hops."}
:::

1. Tap **Continue**.

::: pair
1. On the **Setup Complete** screen, tap **Continue**.

![](/media/get-started/configure-complete.png){#fig:configure-complete alt="The Setup Complete screen, saying the MeshCore device is ready to go."}
:::

<!-- VERIFY: that the presets follow each area's radio regulations.
-->

<!-- VERIFY: the label of the button that moves to the next screen
(Continue). Path hash size: many meshes use 2-byte; some presets now set
one (the list shows 2B and 3B on some presets). Confirm what to recommend
for US readers. After choosing USA, the preset box showed "Canada, USA";
confirm the preset's name. -->

::::

::: result
The app shows the Contacts screen, and the header shows your name and
your radio's battery level. Your contacts list is empty until someone's
advert reaches you.
:::
