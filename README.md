# F1 Driver Performance Dashboard (2015–2025)

A responsive, interactive, self-contained web dashboard for a Formula 1 data analytics portfolio project. It is designed to be published using GitHub Pages and works on desktop and mobile browsers without installing Power BI or Windows.

## Open locally

Open `index.html` in a web browser. No build process, package installation, API key or external JavaScript library is required.

## Publish on GitHub Pages

1. Create a GitHub repository, for example `f1-driver-performance-dashboard`.
2. Upload the contents of this folder to the repository root (make sure `index.html` is at the root).
3. In the repository, open **Settings → Pages**.
4. Under **Build and deployment**, choose **Deploy from a branch**.
5. Select branch `main` and folder `/ (root)`, then save.
6. Wait for GitHub Pages to publish the site. The Pages section will show the public URL.

## Dashboard contents

- Dataset KPI cards: race-result rows, races, drivers and constructors.
- Top-five driver leaderboard by cumulative points.
- Driver points comparison.
- Race wins comparison.
- Interactive driver selector.
- Reliability snapshot using the recorded DNF definition.
- Methodology and interpretation caveats.

## Data provenance and methodology

The analysis is based on the user's supplied F1DB race-results CSV, filtered to seasons 2015–2025. The verified subset contains 4,701 race-result records, 233 unique races, 56 drivers and 21 constructors. There are no duplicate `(raceId, driverId)` keys in the subset.

Top-five cumulative results in the verified analysis:

| Driver | Points | Wins | Podiums |
|---|---:|---:|---:|
| Lewis Hamilton | 3,469.5 | 72 | 132 |
| Max Verstappen | 3,301.5 | 71 | 127 |
| Valtteri Bottas | 1,598 | 10 | 61 |
| Charles Leclerc | 1,588 | 8 | 50 |
| Sebastian Vettel | 1,480 | 14 | 56 |

Recorded DNF count is 635, defined strictly as `positionText = 'DNF'`. The 4,571 denominator is a proxy for starts, defined as a nonblank `gridPositionNumber`; the resulting recorded DNF rate is 13.89%. DNS, DSQ, NC and other statuses are not included in this DNF count.

Points are summed as provided in the source. F1 scoring systems and race calendars changed over the period, so raw cumulative points are not fully normalised across seasons. The supplied results file does not include sprint results, event dates or official driver/constructor display-name dimensions. The leaderboard is an aggregate summary, not a causal ranking of driver skill.

## Important scope note

This is a browser-based portfolio dashboard, **not a native Power BI `.pbix` file**. Power BI Desktop is Windows-only. The dashboard is intentionally self-contained so it can be published from a Mac using GitHub Pages.
