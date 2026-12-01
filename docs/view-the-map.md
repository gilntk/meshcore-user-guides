---
id: view-the-map
type: concept
description: >-
  The Map screen shows where your contacts are on the map. For a contact to
  appear on the map, it must advertise its own location. Plenty of contacts
  don't include their location, so they won't show up on this screen—your
  own radio may not even show up if you haven't configured a location.
---

# View the map

When your radio hears a contact's advert that includes a location, the app
adds that contact to the map in the right spot. Contacts without a location
are still on the Contacts screen. They just don't appear on the map.

The Map screen is different from the **Internet Map** in the header's row
menu (⋮), a website that shows nodes their owners have explicitly
registered on it.

You can also open the map from a contact's details screen. Tap **View on
Map**, and the map zooms in on the area around that contact. View on Map
works only for contacts that advertise a location. For any other contact,
the app shows a message that the contact doesn't have a valid position.

This section explains the controls and features of the Map screen. The
rest of this chapter covers additional tasks that can be performed from the
Map screen.

## Move around the map {#map-move}

::: pair
The map works like other phone maps. Drag to move around, and pinch to zoom
in and out.

When you zoom out far enough that contacts would overlap, the map groups them
into **clusters**. A cluster is a circle with a number showing how many
contacts it holds, and its color changes with its size. As you zoom in,
clusters split into smaller clusters and then into individual contacts.

- **Tap a contact** to open its details screen.
- **Tap a cluster** to zoom in on it.
- **Touch and hold an empty spot** to copy its coordinates or set it as your
  position. See [Set your position from the map](map-set-position.md).

![](/media/view-the-map/map-screen-clusters.png){#fig:map-screen-clusters alt="The Map screen zoomed out over New England and New York. Numbered circles mark clusters of 6, 13, 27, and 246 nodes, and a single repeater icon has a blurred label. The search bar reads Search 293 Nodes, and 4 round buttons run down the right edge, above the tab bar."}
:::

## Markers on the map {#map-markers}

::: pair
Each contact on the map uses the same type icon as on the Contacts screen, as
described in [Manage contacts](manage-contacts.md#contact-types). Another
user shows as a colored circle with the first letter of its name, and a
repeater shows as a radio tower.

When **Show Last Heard** is selected in the filter, each contact has a label
with its name and how long ago your radio last heard it, such as `Town Hall
RPT • 1d`.

![](/media/view-the-map/map-last-heard.png){#fig:map-last-heard alt="The Map screen zoomed in on eastern Massachusetts and southern New Hampshire. Green and yellow numbered clusters are scattered among gray repeater icons and 2 colored user circles, one blue with the letters CP and one teal with the letter I. Each icon has a label next to it, blurred in this screenshot."}
:::

## Map controls {#map-controls}

The search bar sits at the top of the Map screen, and 4 round buttons run
down its right edge.

| Control | Usage |
|------------------------|--------------------------------------------------------|
| Search bar | Finds a contact on the map. The search bar counts the contacts that have a location, such as **Search 293 Nodes**. See [Find a contact on the map](map-find.md). |
| **My location** (crosshair) | Moves the map to your current location (if your phone's location permissions allow it). |
| **Filter** (funnel) | Chooses which contacts appear on the map and how they're shown. See [Filter the map](map-find.md#map-filter). |
| **Layers** (stacked squares) | Chooses the base map that your contacts are drawn on. See [Change the base map](map-change-base-map.md). |
| **Refresh** (circular arrow) | Zooms out to show every contact that has a location. |

: Map controls
