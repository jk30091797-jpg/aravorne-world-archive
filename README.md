# Aravorne: The World Archive

The official player-facing world archive for the homebrew D&D setting Aravorne.

## Live website

https://jk30091797-jpg.github.io/aravorne-world-archive/

## Current features

- Searchable world archive
- Schematic map of the known world
- Kingdoms, settlements, noble houses, notable people, factions, pantheon and history
- Scribe's Desk for browser-local custom entries
- Edit and delete local entries
- JSON backup export and import

## Privacy and publishing

This repository is published using GitHub Pages. Treat everything committed here and everything shown on the live website as public.

The Scribe's Desk stores custom drafts in the browser being used. Those drafts are not automatically uploaded to GitHub or shared with players. Browser-local storage is not a secure DM vault. Do not put private campaign secrets in the public site.

## Private DM archive foundation

The `supabase/schema.sql` file prepares a database table with Row Level Security (RLS) policies. Player-visible records can be read publicly; DM-only records are restricted to their authenticated owner.

The website is **not connected to Supabase yet**. The SQL foundation alone does not create a working login or DM Workshop. Follow [SUPABASE_SETUP.md](SUPABASE_SETUP.md) when ready to create the database. Never put a Supabase service-role key or database password in this repository.

## Project files

- `index.html`: current website
- `supabase/schema.sql`: database schema and access policies for the future private archive
- `SUPABASE_SETUP.md`: setup instructions and security checklist
