# Work Log Ledger — Firebase setup

This build of the tracker stores your data in Firebase instead of the browser, so it
syncs automatically across every device you sign in on (laptop, phone, another
computer). Nothing is kept "local only" once this is configured.

## 1. Create a Firebase project

1. Go to https://console.firebase.google.com and click **Add project**.
2. Give it any name (e.g. "work-log-ledger"). You can disable Google Analytics for
   this project — it isn't needed.

## 2. Turn on Email/Password sign-in

1. In the left sidebar: **Build → Authentication → Get started**.
2. Under **Sign-in method**, click **Email/Password**, toggle it **Enable**, and save.

## 3. Create the Firestore database

1. In the left sidebar: **Build → Firestore Database → Create database**.
2. Choose **Start in production mode** (not test mode), pick any region close to you,
   and click **Enable**.
3. Once created, open the **Rules** tab and replace the contents with the rules in
   `firestore.rules` (included alongside this file), then click **Publish**. This
   makes sure each account can only ever read or write its own data.

## 4. Register a web app and get your config

1. In the left sidebar, click the gear icon → **Project settings**.
2. Scroll to **Your apps**, click the **</>** (web) icon, give it a nickname, and
   click **Register app**. Skip the "Firebase Hosting" checkbox.
3. Firebase shows a `firebaseConfig` object with values for `apiKey`, `authDomain`,
   `projectId`, `storageBucket`, `messagingSenderId`, and `appId`.

## 5. Paste your config into the tracker file

Open `work-log-ledger-firebase.html` in a text editor, find this block near the top
of the `<script>` section (search for `FIREBASE_CONFIG`):

```js
var FIREBASE_CONFIG = {
  apiKey: "YOUR_API_KEY",
  authDomain: "YOUR_PROJECT_ID.firebaseapp.com",
  projectId: "YOUR_PROJECT_ID",
  storageBucket: "YOUR_PROJECT_ID.appspot.com",
  messagingSenderId: "YOUR_SENDER_ID",
  appId: "YOUR_APP_ID"
};
```

Replace each placeholder with the matching value from step 4, and save the file.

## 6. Set your owner email, then create your account

Near the top of the `<script>` section (right under `FIREBASE_CONFIG`) is:

```js
var OWNER_EMAIL = "harshverdhans@cdac.in";
```

Only **this** email gets the starter projects/activities and the historical log
backfill the first time it signs up — every other new account starts completely
blank, with none of that data. If your email is different, change it here before
you sign up.

1. Open the file in a browser (or deploy it — see below) and use the **Create
   account** option once, with the email in `OWNER_EMAIL` and a password, to seed
   your data.
2. If you don't want anyone else to be able to create accounts on your public page
   at all, open the file again and change:
   ```js
   var ALLOW_SIGNUP = true;
   ```
   to
   ```js
   var ALLOW_SIGNUP = false;
   ```
   This only hides the sign-up option in the UI. Leave it `true` instead if you'd
   like to invite others to use the same deployment — each of them gets their own
   private, blank tracker (Firestore's rules, from step 3, already guarantee every
   account can only ever see its own document, regardless of this setting).

## 7. Deploy it (optional — Netlify)

You can host this exact file on Netlify the same way as before:

- Drag the `work-log-ledger-firebase.html` file (rename it to `index.html`) onto
  https://app.netlify.com/drop, or
- Use the Netlify CLI / a connected Git repo.

Once deployed, sign in from any device at that URL and your logs, projects, and
weekly history will all be there — the page keeps a local copy for instant loading
and offline editing, then syncs the moment you're back online.

## Notes

- **Multiple devices at once**: if you edit on two devices within the same few
  seconds, the most recent save wins (last-write-wins) — there's no merge of
  simultaneous edits. In practice, for a single-user daily tracker this is a non-issue.
- **Forgot your password**: this simple build doesn't include a "forgot password"
  flow. If you need one later, it's a small addition using Firebase's
  `sendPasswordResetEmail`.
- **Cost**: Firebase's free ("Spark") tier covers this kind of single-user usage
  comfortably — a handful of reads/writes a day is nowhere near the free quota.
