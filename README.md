# funny-cam-link

A consent-first selfie capture page with a private, password-protected owner gallery.

## Visitor flow
1. The page clearly explains that the front camera will take a selfie and upload it to the administrator's private gallery.
2. The visitor presses **Pranoj dhe vazhdo** and grants camera permission in the browser.
3. The page automatically captures one selfie and uploads it to a private Supabase Storage bucket.
4. The administrator signs in at `/gallery.html` to view photos. Image links are short-lived signed URLs created only after login.

## Configure Supabase
1. Create a project at https://supabase.com/.
2. In **Authentication → Users**, create the administrator user with your email and a strong password. Do not share the password in chat.
3. Copy the administrator user's UUID.
4. In **Project Settings → API**, copy the Project URL and the **publishable key** (it starts with `sb_publishable_`). The older `anon` key also works, but prefer the publishable key. Never use a `secret` or `service_role` key in this repository.
5. Open **SQL Editor**, paste `supabase-setup.sql`, The SQL file in this repository already contains the configured administrator UUID; review it and run it., and run the script.
6. Edit `config.js` and set `supabaseUrl`, `supabasePublishableKey`, and `ownerId` to your project's values.

The storage bucket is private. Anonymous visitors can only upload JPEGs into the administrator's folder. Only the logged-in administrator can list, view, or delete images in their own folder.

## GitHub Pages
The site is configured to publish from `main` and the repository root.

- Visitor page: https://dona2828.github.io/funny-cam-link/
- Private gallery: https://dona2828.github.io/funny-cam-link/gallery.html

## Privacy and operational notes
- The camera and automatic selfie upload are explicitly disclosed before the camera permission prompt.
- Capture happens only after the visitor presses the consent button and grants browser camera access.
- Do not remove or obscure this disclosure.
- The Supabase publishable key is designed for client use; do not publish a secret or service-role key.
- This demo allows public uploads into one owner's folder. There is a 5 MB JPEG-only limit, but a public link can still receive unwanted uploads. For production use, add rate limiting and bot/abuse prevention.
