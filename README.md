# 💪 Max HRP! — setup & update guide

This folder holds the files for your app:

- `index.html`: the whole app (the page your friends open)
- `setup.sql`: creates the database table (you run it once)

It takes about 15 minutes, all in your web browser. You don't need the terminal.

---

## Part 1: Create the free database (Supabase)

1. Go to **https://supabase.com** and click **Start your project**.
2. Sign in with **GitHub** (easiest, since you already have an account).
3. Click **New project**:
   - **Name:** `max-hrp`
   - **Database password:** click **Generate a password** (you won't need it for this app, but save it somewhere just in case).
   - **Region:** East US (closest to Virginia).
   - Click **Create new project** and wait about 1–2 minutes.
4. In the left sidebar, click **SQL Editor**, then **+ New query**.
5. Open `setup.sql` from this folder (double-click it or open it in TextEdit), copy **everything**, and paste it into the editor.
6. Click **Run**. You should see "Success. No rows returned."

## Part 2: Put your keys into the app

1. In Supabase, click **Connect** at the top of the page, or go to **Project Settings → API Keys** / **Data API**.
2. Find these two values:
   - **Project URL**: looks like `https://abcdxyz.supabase.co`
   - **Publishable key** (starts with `sb_publishable_`). If you only see an **anon / public** key, use that one instead.
   - ⚠️ Do **not** use the `secret` or `service_role` key.
3. Open `index.html` in TextEdit. If it opens as a formatted page, go to **TextEdit → Settings → Open and Save** and check
   "Display HTML files as HTML code instead of formatted text", then reopen the file.
4. Search (⌘F) for `SETTINGS`. Replace the two placeholder values:
   ```js
   const SUPABASE_URL = "https://abcdxyz.supabase.co";
   const SUPABASE_KEY = "sb_publishable_xxxxxxxx";
   ```
   Keep the quotes. Save the file.

> The publishable key is meant to be public. The database rules in `setup.sql` only let
> people **read** scores and **add** today's score. Nobody can edit or delete scores from the site.

## Part 3: Put it online for free (GitHub Pages)

1. Go to **https://github.com/new**.
   - **Repository name:** `max-hrp`
   - Set it to **Public** (free GitHub Pages needs this).
   - Click **Create repository**.
2. On the next page, click the link **"uploading an existing file"**.
3. Open the `rotc-pushups` folder in Finder. Select **everything** in it (⌘A): `index.html`, `manifest.json`,
   the `icons` folder, and the others. Drag it all into the box, then click **Commit changes**.
   (The `icons` folder must stay a folder, so drag the folder itself, not just the pictures inside it.)
4. Go to the repo's **Settings → Pages** (left sidebar).
   - Under **Branch**, choose `main` and `/ (root)`, then click **Save**.
5. Wait about 1 minute, then refresh. Your link appears at the top:
   **https://audreystelle.github.io/max-hrp/**
6. Open it on your phone, post a test score, and text the link to the group.

## Put it on your phone like an app

- **iPhone:** open the link in **Safari**, tap **Share** (square with an up arrow), then **Add to Home Screen**, then **Add**.
- **Android:** open the link in **Chrome**, tap **⋮**, then **Add to Home screen** / **Install app**.

It gets the 💪 MAX HRP! icon and opens full-screen. Updates you upload show up automatically.
To change the icon, replace the three pictures in `icons/` (same file names and sizes) and upload them again.

---

## How to update the app later

**Change the challenges:** open `index.html`, find `const CHALLENGES = [`, and edit or add lines.
Keep the same format: `{ title: "…", how: "…" },`. The app moves to the next challenge each day and loops back to the start.

**Upload your change:**
1. Go to `github.com/AudreyStelle/max-hrp`.
2. Click **Add file → Upload files**, drag in the new `index.html`, then click **Commit changes**.
3. The live site updates in about 1 minute. Refresh your phone to see it.

**Fix or remove a bad score** (typo, troll entry): in Supabase, go to **Table Editor → scores**,
click the row, then edit or delete it.

**Merge a name typo** ("jon smith" vs "Jon Smith"): names already match regardless of capitalization.
For actual spelling differences, edit the `name` on the old rows in Table Editor.

## How it works (quick reference)

- "Today" uses Eastern time for everyone, so the day resets at midnight ET.
- If someone posts twice in a day, their **highest** score counts.
- **This week** = Monday through today, adding up each person's best score per day.
- 🔥 **Streak** = how many days in a row they've posted (shown when it's 2 or more).
- Free-tier note: Supabase pauses a free project after about a week with **no** activity. If that happens,
  log in and click **Restore project**. Daily use keeps it awake.
