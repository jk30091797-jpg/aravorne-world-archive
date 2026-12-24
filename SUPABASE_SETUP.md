# Aravorne private archive setup

This repository currently hosts a public, static player archive on GitHub Pages. The Scribe's Desk is a browser-local drafting tool. It is not a secure DM vault and its entries do not automatically publish.

This guide prepares the next stage: a Supabase-backed archive with authenticated DM access and database-enforced separation between player-facing and DM-only entries.

## What this foundation provides

- One archive table for kingdoms, settlements, people, factions, deities, history, legends, quests and items.
- Each record belongs to an authenticated owner.
- Records marked `player` can be read by website visitors.
- Records marked `dm` can only be read by their owner when signed in.
- Only the owner can create, edit or delete their records.
- Row Level Security (RLS) is enabled and policies are created in `supabase/schema.sql`.

## Create the Supabase project

1. Open [Supabase](https://supabase.com/) and create a project.
2. Choose a strong database password and keep it in your password manager. Do not send it in chat or commit it to GitHub.
3. Wait for the project database to finish provisioning.
4. Open **SQL Editor** in the Supabase dashboard.
5. Open `supabase/schema.sql` in this repository, copy its contents into a new SQL query, and run it.
6. In **Authentication → Providers**, enable Email sign-in. For a private owner-only archive, disable public sign-ups after creating your own account, if the dashboard offers that setting for your project.

## Safe connection details

The website will eventually need only:
- Your Supabase project URL.
- Your Supabase publishable key (or legacy anon key).

These are designed for browser use when Row Level Security is correctly configured. They are not passwords, but should still be configured carefully.

**Never place the Supabase `service_role` key, database password, access token, or any secret key in `index.html`, GitHub, or a public message.** The service-role key bypasses RLS.

## Before connecting the website

The database schema is only the secure foundation. The site still needs its sign-in screen, session handling, data loading, save/edit/delete actions, and clear player/DM views. Those must be implemented and tested before storing real campaign secrets.

Test the policies with two accounts:
1. The owner account should be able to create and read its own DM entries.
2. A signed-out visitor should only be able to read entries marked `player`.
3. A different signed-in account must not be able to read or change the owner's DM entries.

Do not treat a hidden navigation link or a front-end-only password as security. Access control must remain enforced by Supabase RLS.

## Current website

[Open the Aravorne World Archive](https://jk30091797-jpg.github.io/aravorne-world-archive/)

The local Scribe's Desk remains available for drafting and JSON backups while the authenticated database features are being built.
