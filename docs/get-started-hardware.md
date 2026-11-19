---
id: get-started-hardware
type: concept
description: >-
  The heart of MeshCore is the MeshCore device: a small board with a LoRa
  radio and a computer that runs the MeshCore firmware. To start using
  MeshCore, you need the device and a few more components.
---

# Get the hardware

## The MeshCore device

Most MeshCore devices are small boards made for hobbyists. They all have two
core parts:

- **A LoRa radio chip.** The device's RF hardware. It transmits and
  receives LoRa signals on your region's band and passes the raw data to
  the MCU.
- **A microcontroller (MCU).** A small computer that runs the MeshCore
  firmware and controls the radio. Most MeshCore devices use one of two
  MCU families that are popular with hobbyists:
  - **nRF52:** uses little power, so the device runs longer on a battery.
  - **ESP32:** uses more power, and can also connect over Wi-Fi.

Many devices add one or both of these:

- **A screen.** Shows messages and status on the device itself. You still
  use the app to read and send messages, but a screen lets you check the
  device without your phone. Some devices with a screen also show a
  Bluetooth pairing code on it.
- **Power management.** A charging circuit and battery connector, and
  sometimes a solar input, so the device can run without a cable.

::: note
It's common to call these parts, together, the radio. This guide does too.
:::

## Additional required parts

Along with the device, you need these:

- **Antenna.** Some devices come with one, and some come with a connector
  for one you buy separately. The antenna has to match the band your device
  is built for: around 868 MHz in the UK and Europe, or 915 MHz in the US,
  Australia, and New Zealand.
- **Power.** Most MeshCore devices run on a battery. Most also have a USB-C
  port, so you can power them from a wall charger, a computer, or a power
  bank.
- **Enclosure.** You can run a bare board on your desk, but most people
  put it in a case. A case protects the board and makes the radio easier to
  carry and handle.
- **USB-C data cable.** You need one to load MeshCore onto your radio and to
  update it later. Some USB-C cables only charge and can't carry data, so
  make sure yours is a data cable.

::: warning
Always connect the antenna before you power on the radio. Transmitting
without an antenna can damage the radio.
:::

## Find your options

At the time of writing, there are many radios that support MeshCore, from
several makers, and new ones keep appearing. Forums, YouTube channels, and
community sites all compare them. These searches are good starting points:

- `MeshCore devices`
- `choosing MeshCore devices`
- `MeshCore device comparison`
- `MeshCore companion hardware`

You can also work backward from the firmware. The MeshCore web flasher, at
[flasher.meshcore.io](https://flasher.meshcore.io), lists every radio the official firmware supports. If a
radio isn't on that list, you can't load MeshCore onto it from the flasher.

<!-- VERIFY: flasher URL, and that its device list is the complete supported list. -->

If there's a mesh in your area, ask the people who run it which radios they
use.

## Put it together

Some MeshCore devices are ready to go out of the box. They include power,
the case, and a screen if the model has one. Others come as separate parts
that you must assemble. That can mean connecting a battery, fitting the
board into a case, attaching an antenna cable, and sometimes soldering.
Follow the maker's instructions for your device.

When it's together, check that it powers on. Most devices light up or show
something on the screen.
