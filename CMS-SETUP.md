# CMS setup (not yet deployed)
1. Create a Supabase project. Apply supabase/migrations/001_cms.sql once via SQL editor or migration tooling.
2. Disable public signups in Auth settings. Create the administrator through the dashboard, verify the email, then run SQL: insert into public.cms_admins(user_id) values ('ADMIN_AUTH_USER_UUID'); Replace the placeholder with the actual UUID. Never grant this table write access to clients.
3. Set the project HTTPS URL and public publishable key in cms-config.js. Never commit a secret/service-role key or password.
4. Set Auth site URL and allowed redirects to the verified deployment origin. Enable MFA before production (MFA enforcement is not implemented by this release).
5. Open admin.html, sign in, create a draft, verify anonymous access cannot read it, publish, verify the hub feed and article URL, unpublish, verify public access is revoked. Test non-admin authenticated insert/update/delete rejection and attempts to modify cms_admins. Test logout and expired sessions.
6. Existing static guides remain available; new articles use the CMS feed. Plain text is intentional to prevent stored HTML injection. No media uploads, public signup, comments, rich-text editor, audit history or scheduling yet. Review CDN dependency and pin/vendor it for production. Dynamic article metadata and sitemap require additional SEO work.
