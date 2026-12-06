# Seattle Alliance for Secure AI Website — Contributor & Agent Guide

This repository hosts the static website for **seattleallianceforsecureai.org**, deployed on Cloudflare Workers Static Assets via GitHub Actions.

## Where to Edit
- Put all site files (HTML, CSS, JS, images, fonts, favicons) inside `public/`.
- Entry point: `public/index.html`. Custom 404 page: `public/404.html`.
- **Do not modify** `wrangler.jsonc`, `.github/workflows/`, or `package.json` unless explicitly asked by a maintainer.

## Local Preview
```bash
npm install
npm run dev
```
This serves `public/` locally at `http://localhost:8787`.

## Git & Deployment Workflow

### 1. Always Work on a Feature Branch
`main` is protected and requires PR approval before merging. Never commit directly to `main`.

```bash
git checkout -b feat/your-change
```

### 2. Deploy to Staging
Staging lives at: **https://seattlesecureaialliance-website-staging.abronow.workers.dev**

You can trigger a staging deploy in any of three ways:
1. **Open or push to a Pull Request** targeting `main` (auto-deploys to staging and comments the preview link on the PR).
2. **Push to the `staging` branch**.
3. **Trigger manually from any branch** via GitHub Actions UI (**Actions → Deploy Staging → Run workflow**) or CLI:
   ```bash
   gh workflow run deploy-staging.yml --ref feat/your-change
   ```

### 3. Deploy to Production
Production lives at: **https://seattleallianceforsecureai.org**

- Open a Pull Request from your branch to `main`.
- Wait for a maintainer to review the staging preview and approve the PR.
- Once merged into `main`, `.github/workflows/deploy.yml` automatically deploys to production.
