# marctrussler.github.io

Personal site, built with [Quarto](https://quarto.org) and published to GitHub Pages by
GitHub Actions (`.github/workflows/publish.yml`). Every push builds the site. Only pushes to
`main` go live. Pushes to other branches attach a downloadable `site-preview` to the Actions run.

## Working on it locally

```sh
quarto preview          # live-reloading local preview
quarto render           # full build into _site/ (also builds the résumé and CV PDFs)
```

There is no R code yet, so only Quarto is needed. You can add R chunks to any `.qmd` page.

## Where things live

| What | File |
|---|---|
| Home page | `index.qmd` |
| Work page (project cards) | `work/index.qmd` |
| Research page (papers, talks, NBC writing) | `research/index.qmd`, built from the data files below |
| Teaching page and course pages | `teaching/index.qmd`, `teaching/IDS.qmd`, `IIS.qmd`, `PoliPol.qmd` |
| Résumé (web page **and** PDF from one file) | `cv/index.qmd` → `/cv/` and `/cv/trussler-resume.pdf` |
| Full academic CV (PDF only) | `cv/full-cv.qmd` → `/cv/trussler-academic-cv.pdf` |
| Papers | `data/publications.yml` |
| NBC News articles | `data/nbc-articles.yml` |
| Talks | `data/talks.yml` |
| Nav, footer, site settings | `_quarto.yml` |
| Look and feel | `styles/site.scss` |
| PDF styling and fonts | `cv/_typst-style.typ`, `fonts/` (IBM Plex, OFL license) |

## Adding a publication

Copy a block in `data/publications.yml` and edit it:

```yaml
- id: APSR2027                 # short unique id
  title: "Paper title"
  authors: "First Author and Marc J. Trussler"
  journal: "American Political Science Review"
  journal_short: "APSR"        # shown in the left column
  date: 2027-01-01             # only the year is shown
  doi: "10.xxxx/xxxxx"
  theme: polling               # polling | elections-media | methods
  featured: true               # optional: show on the home page
  why: "One or two plain-English sentences for people who run polls."
  abstract: "Full abstract (shown behind a + abstract toggle)."
```

Then add a line to the publications list in `cv/full-cv.qmd`. The academic CV is edited by hand.

## Adding an NBC News article

Add a block to `data/nbc-articles.yml`:

```yaml
- title: "Headline"
  date: 2027-03-01
  with: "Co-author names"      # "" if sole author
  type: analysis               # analysis | poll
  featured: true               # optional: show in "Recent analysis" on the home page
  url: https://www.nbcnews.com/...
```

## Adding a talk

Add a block to `data/talks.yml` with `title`, `date`, `venue` and `kind` (e.g. "Invited talk").

## Adding a work item

Copy one `::: {.row-item .work-item}` block in `work/index.qmd` and edit the text.

## Old URLs

Redirects for the old Jekyll site (`/publications/`, `/publication/<id>`, `/about/`, `/resume`,
`/year-archive/`) are set with `aliases:` at the top of each page. The course pages keep their
old addresses (`/teaching/IDS`, `/teaching/IIS`, `/teaching/PoliPol`).
