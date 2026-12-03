# F1 Driver Performance Dashboard (2015–2025)

Self-contained interactive GitHub Pages dashboard built from the supplied F1DB race-results CSV.

## Publish
1. Extract this ZIP.
2. Upload the **contents** of this folder to the root of your GitHub repository.
3. Confirm `index.html` is at the repository root.
4. Open **Settings → Pages**.
5. Select **Deploy from a branch**, branch `main`, folder `/ (root)`, then Save.
6. Open the live URL shown in Settings → Pages after deployment completes.

## Features
- Filters for season, driver and constructor
- KPI cards
- Driver and constructor points charts
- Season points and DNF-rate trends
- Driver leaderboard
- Responsive dark motorsport design
- Full filtered race-result data embedded in `index.html`

## Methodology
Scope: 2015–2025. Wins = `positionNumber = 1`; podiums = positions 1–3; recorded DNF = `positionText = DNF`. Starts* is proxied by nonblank `gridPositionNumber`; it is not an official start definition. DNF rate uses recorded DNF rows divided by rows with a recorded grid position. Points are summed as supplied.

## Limitations
Scoring systems changed over the period; sprint results are not separately included; performance is affected by car, team strategy, regulations and reliability. The supplied table does not provide Grand Prix names or event dates. Driver/constructor labels are generated from IDs.
