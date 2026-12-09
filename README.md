# PixelVault

A starter public browser-game library. The site owner signs in and uploads game files; visitors can browse and play public entries.

## What you need
- A GitHub account
- A Vercel account
- A Supabase account
- An email address for the site owner

## 1. Create the Supabase project
1. In Supabase, create a new project.
2. Open **SQL Editor** and paste in `supabase-setup.sql`.
3. Replace both occurrences of `YOUR_OWNER_EMAIL` in the SQL with your exact owner email, then run it.
4. In **Project Settings → API**, copy the Project URL and the `anon` / publishable key. Never use the `service_role` key in this website.

## 2. Configure the website
Open `index.html` and find:
- `YOUR_SUPABASE_PROJECT_URL`
- `YOUR_SUPABASE_ANON_KEY`
- `YOUR_OWNER_EMAIL`

Replace them with your Project URL, anon/publishable key, and owner email.

## 3. Create the owner login
In Supabase **Authentication → Users**, create/invite the owner user using the same email. Set a password if the dashboard offers that option. If you use the site's Create owner account button instead, only use the exact owner email configured above. Confirm the email if confirmation is enabled.

## 4. Publish with GitHub + Vercel
1. Create a new GitHub repository named `pixelvault`.
2. Upload `index.html` to the repository root.
3. In Vercel choose **Add New → Project**, import that GitHub repository, and deploy. No build command is needed for this static site.
4. Vercel gives you a public `*.vercel.app` address.

## Important limits and safety
- Supabase free plans have storage, bandwidth, file-size and inactivity limits that can change. This starter caps an individual upload at 50 MB; larger files need a different storage plan/design.
- Public game files are downloadable by visitors. Only upload files you own or are licensed/authorized to distribute. Do not upload commercial ROMs, BIOS files, or copyrighted game images unless you have permission.
- Emulator compatibility varies by browser, device, file format and system. Some platforms need BIOS files or cores not included in this basic build.
- This is a starter project, not a guarantee that every listed system will run. Test a legally distributable homebrew game first.
- Keep the Supabase `service_role` key private. This site uses only the public anon/publishable key; database and storage policies enforce owner-only writes.
