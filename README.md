# Persistent Cloud Browser (Railway)

Access a single persistent Chromium browser session from any laptop or mobile browser without re-logging in or repeating device verification.

## Files
- `Dockerfile`: `lscr.io/linuxserver/chromium` configured for Railway (`--disable-dev-shm-usage` to prevent `/dev/shm` tab crashes).
- `railway.toml`: Railway build & app-sleeping configuration.
- `docker-compose.yml`: Local testing setup using Docker.
- `.env.example`: Required authentication & runtime environment variables.

---

## Deploy on Railway (Step-by-Step)

1. **Push to GitHub** (or deploy via Railway CLI with `railway up`).
2. **Create a Railway Project** → **Deploy from GitHub repo** (select this repo).
3. **Add Environment Variables** in Railway (**Service → Variables**):
   - `CUSTOM_USER`: your chosen username
   - `PASSWORD`: a strong password
4. **Add a Persistent Volume** in Railway (**Service → Volumes → Add Volume**):
   - **Mount Path:** `/config`
   - *(This persists all Chromium logins, cookies, and extensions across restarts/redeploys.)*
5. **Generate Public Domain** in Railway (**Service → Settings → Networking → Public Networking**):
   - Set **Target Port** to `3000`.
6. **Open the URL** on your laptop or mobile browser, enter `CUSTOM_USER` & `PASSWORD`, and log into your websites once.

---

## Local Testing (Optional)

1. Copy `.env.example` to `.env` and set a password:
   ```bash
   cp .env.example .env
   ```
2. Start the container:
   ```bash
   docker compose up -d
   ```
3. Open `http://localhost:3000` in your browser.
