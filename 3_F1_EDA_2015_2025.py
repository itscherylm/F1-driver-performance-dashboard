"""
F1 Driver Performance EDA | 2015-2025
Install: pip install pandas matplotlib
Run: python 3_F1_EDA_2015_2025.py f1db-races-race-results.csv
"""
import sys
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

source = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("f1db-races-race-results.csv")
out = Path("f1_eda_outputs")
out.mkdir(exist_ok=True)
df = pd.read_csv(source, low_memory=False)
df["year"] = pd.to_numeric(df["year"], errors="coerce")
df = df[df["year"].between(2015, 2025)].copy()
for col in ["positionNumber", "gridPositionNumber", "points", "laps", "positionsGained"]:
    df[col] = pd.to_numeric(df[col], errors="coerce")
df["points"] = df["points"].fillna(0)
df["is_dnf"] = df["positionText"].astype(str).str.upper().eq("DNF")
df["is_win"] = df["positionNumber"].eq(1)
df["is_podium"] = df["positionNumber"].between(1, 3)

driver = df.groupby("driverId").agg(
    points=("points","sum"), wins=("is_win","sum"),
    podiums=("is_podium","sum"), dnfs=("is_dnf","sum"),
    starts_proxy=("gridPositionNumber","count")
).sort_values("points", ascending=False)
constructor = df.groupby("constructorId").agg(
    points=("points","sum"), wins=("is_win","sum"),
    podiums=("is_podium","sum"), dnfs=("is_dnf","sum")
).sort_values("points", ascending=False)
season = df.groupby("year").agg(
    points=("points","sum"), dnfs=("is_dnf","sum"),
    starts_proxy=("gridPositionNumber","count"), records=("raceId","size")
)
season["dnf_rate_pct"] = season["dnfs"].div(season["starts_proxy"].replace(0, pd.NA)).mul(100)

driver.to_csv(out/"driver_summary.csv")
constructor.to_csv(out/"constructor_summary.csv")
season.to_csv(out/"season_summary.csv")
df.to_csv(out/"cleaned_race_results_2015_2025.csv", index=False)

def bar_chart(series, title, filename, color):
    ax = series.head(10).sort_values().plot(kind="barh", figsize=(10,6), color=color)
    ax.set_title(title); ax.set_xlabel("Points"); ax.set_ylabel("")
    plt.tight_layout(); plt.savefig(out/filename, dpi=160); plt.close()

bar_chart(driver["points"], "Top 10 Drivers by Points (2015-2025)", "driver_points_top10.png", "#e10600")
bar_chart(constructor["points"], "Top 10 Constructors by Points (2015-2025)", "constructor_points_top10.png", "#35b8c8")
season["points"].plot(kind="line", marker="o", figsize=(10,5), title="Total Points by Season")
plt.ylabel("Points"); plt.tight_layout(); plt.savefig(out/"season_points_trend.png", dpi=160); plt.close()
season["dnf_rate_pct"].plot(kind="line", marker="o", figsize=(10,5), title="Recorded DNF Rate by Season")
plt.ylabel("DNF rate (%)"); plt.tight_layout(); plt.savefig(out/"season_dnf_rate.png", dpi=160); plt.close()

print("Rows:", len(df), "Drivers:", df.driverId.nunique(),
      "Constructors:", df.constructorId.nunique(), "Races:", df.raceId.nunique())
print("Outputs saved to:", out.resolve())
