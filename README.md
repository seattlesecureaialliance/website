# Seattle Secure AI Alliance Website

Static website for [seattlesecureaialliance.org](https://seattlesecureaialliance.org), deployed to Cloudflare Workers Static Assets via GitHub Actions.

## Local Development

```bash
npm install
npm run dev
```

## Deployment

Pushing to `main` (or triggering the **Deploy Website** workflow manually) runs Wrangler to deploy everything in `public/` to Cloudflare Workers and binds `seattlesecureaialliance.org` and `www.seattlesecureaialliance.org`.

To validate packaging locally without deploying:

```bash
npm run deploy:dry-run
```
