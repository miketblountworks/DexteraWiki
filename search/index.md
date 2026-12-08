---
title: Dextera Search
section: search
permalink: /search/
description: Dextera Search is an on-device file search app from Dextera Labs. Alpha, coming soon. It is not Dextera Launcher.
---

<div class="pill-row">
  <span class="status-pill alpha">Alpha</span>
  <span class="status-pill soon">Coming soon</span>
</div>

**Dextera Search** looks through files and folders on this phone. It is a separate app from [Dextera Launcher]({{ '/launcher/' | relative_url }}), made by the same company, **Dextera Labs LLC**.

It is in alpha and is not on the public Google Play store yet. This page describes the app as it works now.

## What it does

You open Dextera Search, allow All files access, and type a file or folder name. Results show the name, the folder it is in, and the kind of file. Tap a result to open it in whichever app already handles that kind of file.

It can look across shared storage: the phone's shared folders, Downloads, an SD card, and a USB drive. It skips other apps' private folders (`Android/data` and `Android/obb`).

The list of names is indexed on the phone. That index is not uploaded.

## All files access

Android does not offer one picker that covers the whole phone. From Android 11 on, the folder picker also refuses the storage root and Downloads. Dextera Search asks for All files access because its job is one search over shared storage, including those places.

The permission screen is Android's own settings page for Dextera Search. A button inside the app cannot grant it.

Dextera Launcher does not receive this permission. The launcher still searches only the folders you add inside the launcher.

## Also show results in Dextera

If Dextera Launcher is installed, you can allow file results from Dextera Search to appear there too. That choice is separate from All files access. Search inside Dextera Search works either way.

When that link is on, a search you start can show file names, folders, and file types in the launcher. Opening a file still goes through Dextera Search. The launcher does not get a listing of the disk on its own.

## What it does not do

- It is not a home screen, and it does not replace Dextera Launcher.
- It has no Dextera account, no ads, and no analytics.
- It does not use the internet. Filenames and the index stay on the device.
- It does not read other apps' private folders.

## Policies

| Page | Use it when you want to… |
|------|--------------------------|
| [Privacy policy]({{ '/search/privacy/' | relative_url }}) | How Dextera Search handles information |
| [Delete data]({{ '/data-deletion/#dextera-search' | relative_url }}) | Remove Dextera Search data from the phone |
| [Contact]({{ '/contact/' | relative_url }}) | Email Dextera Labs |

The [launcher privacy policy]({{ '/privacy/' | relative_url }}) is a different document. It covers the home screen, not this app.
