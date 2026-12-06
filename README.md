# Seattle Secure AI Alliance Website

Static website for [seattlesecureaialliance.org](https://seattlesecureaialliance.org), deployed to Cloudflare Workers Static Assets via GitHub Actions.

## Local Development

```bash
npm install
npm run dev
```

## Staging & Production Deployments

- **Staging** (`https://seattlesecureaialliance-website-staging.abronow.workers.dev`):
  - Automatically deploys on any same-repo Pull Request to `main`, push to `staging`, or manual **Deploy Staging** workflow run (`workflow_dispatch`).
- **Production** (`https://seattlesecureaialliance.org` and `https://www.seattlesecureaialliance.org`):
  - Protected `main` branch requires an approved Pull Request. Merging to `main` automatically runs **Deploy Website**.

To validate packaging locally without deploying:

```bash
npm run deploy:dry-run
npx wrangler deploy --env staging --dry-run
```
