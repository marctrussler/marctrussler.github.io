# Open items for Marc

Everything here is either a fact Claude did not have or something written for you that needs a check.
Placeholders appear on the site as yellow `TODO:` highlights. Before going live, run
`grep -rn "TODO" --include=*.qmd --include=*.yml .` and clear them all.

## Facts needed ([ASK MARC] items from the brief)

- [ ] **Start years** for both current roles: NBC News Decision Desk and PORES (`cv/index.qmd`, `cv/full-cv.qmd`).
- [ ] **Which election cycles** you've worked on the Decision Desk (`cv/index.qmd`).
- [ ] **2–3 résumé bullets on PORES work** (`cv/index.qmd`).
- [ ] **JOP title:** the site and data say "Knock out Blows or the Status Quo?". Claude believes the published title is "Knockout Blows or the Status Quo?". Confirm, then fix it in `data/publications.yml` and `cv/full-cv.qmd`.
- [ ] **Ongoing nonresponse work:** the Work page ("Partisan nonresponse" card) mentions the Michigan talk as follow-up work, and the résumé describes the paper in progress (≈2M responses, five-firm experiment). OK to show publicly? If not, delete those sentences.
- [ ] **Co-authors on "Partisan Nonresponse All the Way Down"**: Clinton and Lapinski? (`cv/index.qmd`, `cv/full-cv.qmd`).
- [ ] **More talks**: AAPOR and other invited talks (`data/talks.yml`, `cv/index.qmd`, `cv/full-cv.qmd`).
- [ ] **Contact links:** keep X, replace it, or add Bluesky or LinkedIn? (home page contact section, résumé header). Also confirm trussler@sas.upenn.edu as the public email.
- [ ] **Photo:** `images/headshot.jpg` is cropped from the existing PORES photo. Replace it if you have a newer one (keep a portrait ratio of about 5:6).
- [ ] **Terms taught** for each course (`teaching/index.qmd`, `teaching/IDS.qmd`, `teaching/IIS.qmd`, `teaching/PoliPol.qmd`, `cv/full-cv.qmd`).
- [ ] **PSCI 3802 course description** (it currently says TODO; the old site said "Details to come") (`teaching/PoliPol.qmd`).
- [ ] **Full academic CV extras:** service, refereeing, grants, awards (`cv/full-cv.qmd`).

## Please verify (Claude filled these in, but they are unchecked)

- [ ] **Co-authors on all 7 papers** (`data/publications.yml`, `cv/full-cv.qmd`). Crossref could not be reached from the build environment, so they were filled in from memory:
  - POQ 2022: Joshua D. Clinton, John S. Lapinski, Marc J. Trussler
  - Science Advances 2020: Joshua D. Clinton, Jon Cohen, John S. Lapinski, Marc J. Trussler
  - JOP 2019: Joshua D. Clinton, Andrew Engelhardt, Marc J. Trussler
  - BJPolS 2020: sole author
  - LSQ 2020: sole author
  - IJPP 2014: Marc Trussler, Stuart Soroka
  - Political Behavior 2017: Cindy D. Kam, Marc J. Trussler
- [ ] **Publication years:** the old site's years were kept (BJPolS, LSQ and Science Advances are all 2020). Some of these may have a different print year.
- [ ] **NBC article dates marked approximate** (`approx: true` in `data/nbc-articles.yml`, shown with "~"): polling averages (2026-09), health insurance poll (2025-12), redistricting poll (2025-09), Gen Z Harris/Trump poll (2024-09).
- [ ] **Quoted, byline not confirmed:** "Poll: Trump's ratings on immigration tumble as Americans lose confidence in his top issue" (2026-02). It is **not** on the site. Add it to `data/nbc-articles.yml` if you have a byline.
- [ ] **"Why it matters" notes** under each paper (`data/publications.yml`, field `why`): written from the abstracts and aimed at pollsters. Edit freely.
- [ ] **Home page "About" bio and the Work page cards**: written from the brief and the existing site. Check the wording.
- [ ] **Course materials:** the IDS and PoliPol sites are linked as "course materials". Only the IIS textbook is described as written by you. Change this if you wrote the others too.
- [ ] **Footer date** ("updated 2026-12") is set by hand in `_quarto.yml`.

## Going live (one-time)

1. Preview the branch: every push builds the site, and the rendered site is attached to the GitHub Actions run as a "site-preview" artifact. Or run `quarto preview` locally.
2. In the repository settings, go to **Settings → Pages → Build and deployment → Source** and choose **GitHub Actions** (it is currently "Deploy from a branch", which runs Jekyll).
3. Merge the branch into `main`. The workflow publishes the site.
4. Check the old URLs: `/publications/`, `/teaching/`, `/cv/`, `/teaching/IDS`, `/teaching/IIS`, `/teaching/PoliPol`, `/publication/POQ2022`.
