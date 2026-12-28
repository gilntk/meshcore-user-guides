---
id: config-backup-restore
type: task
description: >-
  It's useful to create a backup of your configuration and save it somewhere
  safe. Doing so will protect you in case you lose your radio or your app
  gets corrupted. The backup file lets you save your mesh identity, local
  settings, channels, and contacts. Other ideal moments to create a backup
  are before you reset your radio, install new firmware, or upgrade to a new
  radio.
app_version: "1.52"
---

# Save and restore your config

## Back up your configuration {#export-config}

::: prereq
- Your radio is paired and connected.
:::

:::: steps

1. Tap the Settings icon (gear), and scroll down to **Extra Tools**.

::: pair
1. Tap **Export Config**. A spinner appears while the app gets your
   configuration ready, which can take some time.

![](/media/config/export-config-menu.png){#fig:export-config-menu alt="The Settings screen, scrolled to the Extra Tools section. The rows, top to bottom, are Import Config, Export Config, Export App Database, Purge Data, Bug Reporting, Debug Logs, Command Line, Factory Reset, and Reboot."}
:::

::: pair
1. Select the data to back up. Usually it's easiest to tap **Select All**.

   The most important information to save is your identity key. Make sure
   **Private Identity Key** is selected. This key is your identity on the
   mesh. When you restore it, other users continue to see you as the same
   node.

![](/media/config/export-config-select.png){#fig:export-config-select alt="The Export Config screen, with a checkmark at the upper right. Below the message Please select data to export are the Select All and Deselect All buttons, and then a list with an empty check box beside each item: Name, Private Identity Key, Radio Settings, Position Settings, and Other Settings. The text under Private Identity Key says that your private key must be kept secret and should only be exported as a backup."}
:::

1. Tap the checkmark at the upper right. Your phone's file browser opens.

1. Choose a folder for the backup file.

::: pair
1. Enter a descriptive file name, such as `12-27-MC-Backup`.

![](/media/config/export-config-save.png){#fig:export-config-save alt="The iPhone file browser, showing folders on the phone. The Save button is at the upper right. In the Save as field along the bottom, the file name is 12-27-MC-Backup."}
:::

1. Tap **Save**.

::::

::: result
A **Success** message appears with the text **Config Exported!**, and the
backup file is saved to the folder you chose.
:::

::: warning
Keep the backup file private. Your private identity key can be used to
impersonate you on the mesh.
:::

The backup file doesn't include your messages. To keep a copy of them, see
[Save your messages](#export-app-database).

## Restore your configuration {#import-config}

**Prerequisite:** Your radio is paired and connected.

1. Tap the Settings icon (gear), and scroll down to **Extra Tools**.
2. Tap **Import Config**.

::: pair
3. Tap **Select File**. Your phone's file browser opens.

![](/media/config/import-config-select-file.png){#fig:import-config-select-file alt="The Import Config screen before a file is chosen. In the middle of the screen, below a file icon, are the words Import Config and Select a companion configuration file, and then the Select File button."}
:::

4. Tap your backup file. The file opens right away, and the app lists the
   data in it.

::: pair
5. Select the data to restore, or tap **Select All**. Nothing is selected
   by default.

![](/media/config/import-config-select.png){#fig:import-config-select alt="The Import Config screen, with a checkmark at the upper right. Below the message Please select data to import are the Select All and Deselect All buttons, and then a list with a selected check box beside each item: Name, Private Identity Key, Radio Settings, Position Settings, and Other Settings. The text under Private Identity Key says that importing this private key will overwrite your current identity."}
:::

::: pair
6. Tap the checkmark at the upper right. A spinner replaces the checkmark,
   and the message at the top of the screen shows the progress. Contacts can
   take a while if you have a lot of them.

![](/media/config/import-config-progress.png){#fig:import-config-progress alt="The Import Config screen during an import. A spinner is at the upper right where the checkmark was, and the message at the top reads Importing: Contacts (57/350). The items in the list below it are still selected."}
:::

When the import is done, a **Success** message appears, and your radio has
the data you selected. This restoration procedure excludes restoring your
messages in the app.

## Save your messages {#export-app-database}

The app keeps your messages in a database on your phone. You can export this
database to keep a copy that you can read and search on a computer.

1. Tap the Settings icon (gear), and scroll down to **Extra Tools**.
2. Tap **Export App Database**. Your phone's file browser opens.
3. Choose a folder for the file.
4. Enter a descriptive file name, such as `meshcoreappdb.db`.
5. Tap **Save**.

A **Success** message appears with the text **Database Exported**, and the
file is saved to the folder you chose.

The file is a SQLite database. To read it, copy it to a computer and open it
with a SQLite viewer, such as DB Browser for SQLite.

::: warning
The file isn't encrypted. Anyone who has it can read your messages, use your
channel keys to read your private channels, and see any passwords you've
saved. Keep it private.
:::

### MeshCore app database contents {#app-database-contents}

The following table lists the data in the file. All of it is stored without
encryption.

| Data | What's included |
|---|---|
| Channel messages | The text, time, number of hops, and signal quality of each message. The text of a message you receive starts with the sender's name. |
| Heard repeats | The path, time, and signal quality of each repeat your radio heard of a channel message. |
| Direct messages and chat room messages | The text, time, sender, recipient, and delivery status of each message. |
| Channels | The name, secret key, notification settings, message retention, and any unsent draft for each channel. |
| Contacts | The name, public key, type, position, path, and last advert time of each contact, along with any unsent draft. |
| Saved passwords | The repeater admin and room server passwords you've saved, as plain text. |
| Discovered contacts | The name, public key, type, position, path, and last advert time of each node your radio has heard. |
| Blocked senders | The name of each sender you've blocked in a channel, and how many of their messages were blocked. |
| Other data | Quick messages, telemetry readings, region keys, and command line history. |

Your private identity key and radio settings aren't in this file. To save
them, use **Export Config**.
