# MBN SEO Skills Assessment

A lightweight, 10-question SEO assessment for contractor qualification at My Biz Niche. Submissions are saved to Supabase and results are shown instantly.

## Files

| File | Purpose |
|------|---------|
| `index.html` | Assessment form — collects name, email, and 10 answers |
| `results.html` | Results page — shows score and skill band |
| `schema.sql` | Supabase table + RLS policies — run once in the SQL editor |
| `README.md` | This file |

## Setup

### 1. Supabase

1. Open your project at [https://jphzpiquolmrpmbafokd.supabase.co](https://jphzpiquolmrpmbafokd.supabase.co)
2. Go to **SQL Editor** and paste the contents of `schema.sql`, then run it
3. Copy your **anon/public** key from **Project Settings → API**

### 2. Add your anon key

In `index.html`, replace the placeholder on this line:

```js
const SUPABASE_ANON_KEY = 'YOUR_SUPABASE_ANON_KEY';
```

### 3. Deploy

Push to GitHub and connect to **Netlify** or **Cloudflare Pages** for free static hosting — no build step needed.

```bash
git add .
git commit -m "Initial build — MBN SEO skills assessment"
git push -u origin main
```

## Scoring Bands

| Score | Band |
|-------|------|
| 8–10 | Strong Foundation |
| 5–7  | Developing Knowledge |
| 0–4  | Beginner Level |

## Viewing Submissions

In Supabase, go to **Table Editor → assessments** to see all responses. You can also query via SQL:

```sql
select name, email, score, total, created_at
from assessments
order by created_at desc;
```
