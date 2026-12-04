# Substack → `leotam.github.io` Migration & Owned-Platform Playbook

All 86 public posts from `amicusai.substack.com` have been migrated to this repository (81 posts under `_posts/` at `/p/<slug>/` + 5 `/p/<slug>/` redirect stubs pointing to pre-existing blog URLs, 169 local images, 2 local MP4 videos, and 36 podcast MP3s hosted on GitHub Pages).

## 1. Publish Live (Podcast Media Repo + Git Push)

Authenticate `gh` as `leotam` (or switch accounts) and run the single publish script:

```sh
gh auth login   # or: gh auth switch --user leotam
./scripts/publish-media-release.sh
```

This copies all 36 NotebookLM Audio Overview MP3s (~443 MB) from `marketing-studio/substack/migrated-audio/` into the `leotam/podcast-media` repo and pushes it. That repo's Pages site serves each file at `https://leotam.github.io/podcast-media/episodes/<file>.mp3` with `Content-Type: audio/mpeg`. GitHub **Releases** serve `application/octet-stream`, which Apple Podcasts and Spotify reject, so do not move the audio back to Releases.

## 2. Wire Up Your Owned Email Funnel (Kit / Beehiiv / Buttondown)

Right now `_includes/subscribe-box.html` works immediately with RSS + Podcast RSS feeds. To activate direct email capture with zero third-party reader siphoning:

1. Export your existing subscriber CSV from Substack (**Settings → Exports → Subscribers**).
2. Import the CSV into your owned email tool:
   - **Kit (ConvertKit)** *(recommended for B2B/startup onboarding)*: create an inline form and copy its form action URL (`https://app.kit.com/forms/<FORM_ID>/subscriptions`). Set `email_field: "email_address"`.
   - **Buttondown**: set `form_action: "https://buttondown.com/api/emails/embed-subscribe/<USERNAME>"` and `email_field: "email"`.
   - **Beehiiv**: set `form_action` to your Beehiiv form endpoint and `email_field: "email"`.
3. Paste `form_action` into `_config.yml` under `newsletter:` and push.

## 3. Transfer SEO Authority from Substack

1. **Google Search Console**: verify `https://leotam.github.io` and submit `https://leotam.github.io/sitemap.xml`.
2. **Pin a Migration Notice on Substack**: publish one short pinned post on `amicusai.substack.com` directing readers to `https://leotam.github.io` and `https://leotam.github.io/podcast/` (avoid deleting Substack outright until Google re-indexes the new canonical pages).
3. **Podcast Directories**: submit `https://leotam.github.io/podcast.xml` to Apple Podcasts Connect, Overcast, and Spotify for Podcasters so listeners follow the AI Paper Reviews series independently.
4. **Custom Domain (Optional)**: if you later move this blog to `blog.amicus.ai` or a personal domain, add a `CNAME` file and update `url:` in `_config.yml` — canonical tags, JSON-LD, sitemap, and RSS feeds update automatically.

## 4. Optional Enhancements in `_config.yml`

- **Analytics**: Universal Analytics (`UA-80714260-1`) has been removed. Add `analytics.plausible_domain`, `analytics.cloudflare_token`, or `analytics.ga4_id` in `_config.yml` when ready.
- **Comments (Giscus)**: enable GitHub Discussions on `leotam/leotam.github.io`, get your `repo_id` and `category_id` from [giscus.app](https://giscus.app), and fill them under `comments:` in `_config.yml`.

## 5. Automated Future Publishing (`amarketing`)

`amarketing/studio/substack/pipeline.py` now defaults to `--target blog` (`PAPER_SERIES_TARGET=blog`), using `blog_publish.py` to generate future NotebookLM paper review posts directly into `_posts/`. Once `gh` is authenticated as `leotam`, pass `--push` (or set `BLOG_PUSH=1` in the `ai.amicus.openclaw.substack` launchd plist) for automated audio pushes to `leotam/podcast-media` and `git push`.
