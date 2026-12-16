# Weekwise v3 - Password + email-link login

## Update your current website
1. Keep your existing `.env.local` and Supabase project.
2. Replace `src/main.jsx` and `src/style.css` with the files in this ZIP. No new SQL is required for authentication.
3. Restart with `npm run dev`.
4. While signed in through your existing email link, choose **Set password** in the sidebar. Choose a strong new password (at least 8 characters).
5. Next time, select **Password** on the sign-in page, or **Email link** if preferred.

The login page also has a **Forgot password?** option. Reset and email-link emails are subject to Supabase email sending limits. Password login itself does not require a new email each time.

## Supabase configuration
In Supabase > Authentication > Providers > Email, keep Email enabled. If you already have an account signed in through a magic link, setting a password with **Set password** should not require a new sign-up. Keep the same browser origin to preserve the session. Supabase client explicitly uses persistent session storage and token refresh.

## Notes
- No database schema changes needed for this update. Keep `tracker_options` and `time_blocks` as configured.
- Never add `.env.local` to a public repository or share it.
- Dependencies could not be installed in the build environment, so the update has not passed a full local build. If you see an error, share the terminal output.
