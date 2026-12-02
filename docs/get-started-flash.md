---
id: get-started-flash
type: task
description: >-
  Flashing your radio is the process of loading the MeshCore firmware onto
  your MeshCore device. For your first setup, the most direct way to do it
  is with the MeshCore web flasher.
---

# Flash your radio

The web flasher lets you plug your device into your computer with a USB-C
data cable and install the version of the MeshCore firmware you choose.
There are other ways to load firmware onto a MeshCore device, but the web
flasher is the most direct. Later updates can also happen wirelessly, but
that's a different process.

<!-- STUB: "Update your radio" goes in the Radio Admin Guide. See backlog. -->

Many devices ship with Meshtastic installed. Meshtastic is another mesh
messaging system that runs on the same kinds of radios. When you use the web
flasher, it replaces Meshtastic with MeshCore. Flashing doesn't harm the
device, but it erases everything on it, including its settings and
identity. You can switch between MeshCore and Meshtastic later by flashing
the other firmware, and you'll set the device up again each time.

The flasher lists several kinds of firmware for each device. For a
companion, you only need to make one choice: how the app connects to your
radio.

- **Companion Bluetooth.** The app on your phone connects to the radio
  wirelessly. Most people choose this, because the radio can stay in a
  pocket or bag while you use your phone.
- **Companion USB.** The app connects to the radio over a USB cable. Choose
  this if you'll use the radio with a computer, or if your device doesn't
  have Bluetooth.

The other roles in the list, such as Repeater and Room Server, are for
radios that serve the mesh rather than a person, so you can skip them for
now.

::: prereq
- You access the web flasher with a Chromium-based browser, such as Chrome
  or Edge.
- Your MeshCore device is powered on.
- You have a USB-C data cable.
:::

<!-- VERIFY: browser requirement. The flasher uses Web Serial, which works
in Chromium-based browsers. -->

:::: steps

1. Plug your device into your computer with the USB-C data cable.

1. In your browser, go to the web flasher at
   [flasher.meshcore.io](https://flasher.meshcore.io).

::: pair
1. Scroll the list and select your device.

![](/media/get-started/flash-choose-device.png){#fig:flash-choose-device alt="The web flasher's Choose device screen, with a list of supported devices."}
:::

::: pair
1. Choose the firmware role. For your first radio, choose **Companion
   Bluetooth**.

![](/media/get-started/flash-choose-role.png){#fig:flash-choose-role alt="The Choose role screen, with Companion Bluetooth among the firmware roles."}
:::

::: pair
1. Leave the latest firmware version selected, and select **Erase
   Flash**. For a first installation, this clears whatever was on the
   radio before.

![](/media/get-started/flash-choose-version.png){#fig:flash-choose-version alt="The firmware version screen for the selected device, with the latest version selected and a link to its release notes."}
:::

1. Click **Flash**.

::: pair
1. When your browser asks to connect to a serial port, select your radio
   and click **Connect**. The prompt looks different on each operating
   system. This one is from Windows.

![](/media/get-started/flash-serial-port.png){#fig:flash-serial-port pdf-width="60%" alt="The browser's prompt on Windows that the flasher wants to connect to a serial port, listing the radio's USB port, with Connect and Cancel buttons."}
:::

::: pair
1. Wait while the flasher shows its progress.

![](/media/get-started/flash-in-progress.png){#fig:flash-in-progress alt="The flasher's console during flashing, with progress shown as a percentage."}
:::

::: pair
1. After a few minutes, the flasher page reports that flashing has
   completed. Click **Close**.

![](/media/get-started/flash-complete.png){#fig:flash-complete alt="The flasher's console after flashing, with the message Flashing complete."}
:::

1. Unplug the radio from the cable and turn it on. The first startup takes
   a few minutes.

<!-- VERIFY: flasher's wording for the version choice, Erase Flash, Flash,
and Close. -->

::::

::: result
Your radio runs the latest MeshCore companion firmware for Bluetooth, and
it's ready to connect to the MeshCore app.
:::
