# Nexus ⚡

> A personal content curator and task manager. Your command center for staying on top of tasks, news, videos, and the things that matter.

## What it does

- **Dashboard** — Daily brief with tasks due today, overdue items, and top unread content
- **Tasks** — Full task manager with priorities, due dates, tags, and recurring tasks
- **News Feed** — Save articles manually or via RSS; filter by category
- **Video Queue** — YouTube / video link tracker with watched/unwatched status
- **Saved** — Unified reading list across all content types
- **AI Summarization** — Summarize saved articles via the Anthropic API _(optional)_

## Tech stack

| Layer | Choice |
|---|---|
| Framework | Next.js 14 (App Router) |
| Language | TypeScript |
| Styling | Tailwind CSS |
| Components | shadcn/ui + Radix primitives |
| Database | Supabase (Postgres) |
| Data fetching | TanStack Query (React Query) |
| State | Zustand |
| Deployment | Vercel |

## Getting started

### 1. Clone the repo

```bash
git clone https://github.com/your-username/nexus.git
cd nexus
```

### 2. Install dependencies

```bash
npm install
```

### 3. Set up Supabase

1. Create a free project at [supabase.com](https://supabase.com)
2. Go to **SQL Editor** and run the contents of `supabase/schema.sql`
3. Copy your project URL and anon key from **Project Settings → API**

### 4. Configure environment

```bash
cp .env.example .env.local
# Fill in your Supabase credentials in .env.local
```

### 5. Run the dev server

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000).

## Project structure

```
nexus/
├── app/                    # Next.js App Router pages
│   ├── dashboard/          # Home dashboard
│   ├── tasks/              # Task manager
│   ├── feed/               # News feed
│   ├── videos/             # Video queue
│   └── layout.tsx          # Root layout with sidebar
├── components/
│   ├── layout/             # Sidebar, Providers, shell
│   ├── tasks/              # Task-specific components
│   └── content/            # Article/video components
├── lib/
│   ├── supabase/           # DB client + data access functions
│   ├── hooks/              # React Query hooks (useTasks, useContent)
│   └── utils/              # cn(), formatDate(), etc.
├── types/                  # TypeScript types (Task, ContentItem, etc.)
└── supabase/
    └── schema.sql          # Run this to set up your database
```

## Deployment

### Vercel (recommended)

```bash
npm i -g vercel
vercel
```

Add your environment variables in the Vercel dashboard under **Settings → Environment Variables**.

## Roadmap

- [ ] RSS feed auto-import (via cron/edge function)
- [ ] AI summarization via Anthropic API
- [ ] Daily brief email digest
- [ ] Tag management UI
- [ ] Keyboard shortcuts
- [ ] Search across all content
- [ ] Mobile PWA support

## License

MIT
