---
id: get-started-overview
type: concept
description: MeshCore is a messaging system that runs on LoRa radios. You send messages from your own radio, and a network of repeaters carries them to other people.
---

# How MeshCore works

## LoRa radios

LoRa (short for "long range") is a spread-spectrum modulation developed by Semtech for sending small amounts of data over long distances at very low power. It runs on license-free bands, around 868 MHz in the UK and Europe and 915 MHz in the US, Australia, and New Zealand, so you don't need an amateur radio license to use it.

## Repeaters and companions

MeshCore is a mesh networking protocol that runs on LoRa radios. Each radio runs firmware for one role:

- **Repeater:** a fixed radio, often on a roof or a mast, that passes messages along to other radios. Repeaters form the network.
- **Companion:** the radio you use. It sends and receives your messages. It doesn't pass along anyone else's.

When you send a message, your companion transmits it, and any repeater that hears it passes it on.

![Alice's companion sends a message, and every repeater that hears it passes it on.](/media/get-started/overview-mesh.svg){alt="Alice's companion sends a message to a nearby repeater. Arrows, each carrying a small document icon, show the message spreading from repeater to repeater across a mesh of four repeaters."}

As a new user, you'll most likely join a mesh that already exists. Other people in your area have set up repeaters, and those repeaters are already passing messages. You set up a companion and use the network they built.

Anyone can set up a repeater, and the people who do usually use companions too. Each new repeater extends the network's reach. A local mesh is built and run by the people who use it.

## How messages travel

By default, MeshCore floods messages. Every repeater that hears a message rebroadcasts it, so the message spreads across the mesh in all directions. No one chooses the path in advance, and several copies can travel at once.

A companion doesn't need to be in range of the sender. It only needs to hear one repeater that has the message.

![The message reaches Bob's companion on the far side of the mesh.](/media/get-started/overview-receive.svg){alt="Alice's companion sends a message into a mesh of four repeaters. Arrows, each carrying a small document icon, show the message spreading from repeater to repeater. Bob's companion, linked to only the lower-right repeater, receives it."}

Delivery is best effort:

- **Channel messages** go to everyone who can hear them. You don't get confirmation that anyone received a message, but the app shows which repeaters relayed it.
- **Direct messages** to one person are acknowledged when they arrive, and the app retries when they aren't. After two companions have exchanged messages, your companion can send along the path that worked instead of flooding.

Ways to test the network and control how messages are routed are covered in the MeshCore Advanced Topics Guide.

## Your companion and the app

You use your companion through the MeshCore app on a phone or computer. The app connects to the radio by Bluetooth, Wi-Fi, or a USB cable. You read and write messages in the app, and the companion handles the radio.

When Alice sends Bob a message, it goes from her app to her companion, across the mesh to Bob's companion, and then to Bob's app. The app and the companion usually talk over Bluetooth, and companions and repeaters talk to each other over LoRa. Your phone has no LoRa radio, so it needs the companion to reach the mesh.

Alice and Bob each see the same conversation, with their own messages on the right.

![Alice and Bob each read and write messages in the app, on a phone connected to their own companion.](/media/get-started/overview-app.svg){alt="On the left, Alice's phone runs the MeshCore app and is connected to Alice's companion. The phone and companion are linked by Bluetooth. A message travels by LoRa from her companion into a local MeshCore network of repeaters, and out by LoRa to Bob's companion, which is linked by Bluetooth to his phone on the right. Both phones show the same conversation, with each person's own messages on the right."}

## What this guide covers

MeshCore carries text messages and small amounts of other data, such as telemetry: battery level, location, and sensor readings. The app does two jobs:

- It lets you communicate with other people through your companion.
- It lets repeater operators manage their repeaters.

This guide covers communicating. Managing repeaters is covered in the MeshCore Radio Admin Guide.

This overview covers only what you need to use the app. For more about how MeshCore works, see the official documentation at docs.meshcore.io.
