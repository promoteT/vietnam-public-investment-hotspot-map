"""Generate lightweight portfolio visuals from CSV outputs.

This script keeps the repository focused on SQL and strategy by rendering
static PNG charts from the final output tables. It reads the CSV files under
`outputs/`, creates `visuals/` if needed, and saves three charts:

1. Province hotspot ranking
2. Opportunity-risk matrix
3. Score decomposition
"""

from pathlib import Path

import matplotlib.pyplot as plt
import pandas as pd


ROOT_DIR = Path(__file__).resolve().parents[1]
OUTPUTS_DIR = ROOT_DIR / "outputs"
VISUALS_DIR = ROOT_DIR / "visuals"

RANKING_CSV = OUTPUTS_DIR / "province_hotspot_ranking.csv"
MATRIX_CSV = OUTPUTS_DIR / "opportunity_risk_matrix.csv"


def style_matplotlib() -> None:
    """Apply a clean, presentation-friendly style once for all charts."""
    plt.style.use("default")
    plt.rcParams.update(
        {
            "figure.dpi": 150,
            "savefig.dpi": 200,
            "font.size": 10,
            "axes.titlesize": 14,
            "axes.titleweight": "bold",
            "axes.labelsize": 11,
            "axes.edgecolor": "#D0D7DE",
            "axes.linewidth": 0.8,
            "axes.facecolor": "white",
            "figure.facecolor": "white",
            "grid.color": "#E5E7EB",
            "grid.linestyle": "--",
            "grid.linewidth": 0.8,
            "xtick.color": "#1F2937",
            "ytick.color": "#1F2937",
            "text.color": "#111827",
            "legend.frameon": False,
        }
    )


def load_data() -> tuple[pd.DataFrame, pd.DataFrame]:
    """Read the output CSV files used by the visualization layer."""
    ranking = pd.read_csv(RANKING_CSV)
    matrix = pd.read_csv(MATRIX_CSV)
    return ranking, matrix


def annotate_bar_values(ax, values: pd.Series) -> None:
    """Place concise value labels at the end of horizontal bars."""
    for index, value in enumerate(values):
        ax.text(value + 1.2, index, f"{value:.1f}", va="center", ha="left", fontsize=9)


def generate_hotspot_ranking(ranking: pd.DataFrame) -> None:
    """Create a sorted horizontal bar chart of final hotspot scores."""
    ranking_sorted = ranking.sort_values("final_hotspot_score", ascending=True)

    fig, ax = plt.subplots(figsize=(10, 6.5))
    bars = ax.barh(
        ranking_sorted["province_name"],
        ranking_sorted["final_hotspot_score"],
        color="#1F5A91",
        edgecolor="none",
        height=0.68,
    )

    ax.set_title("Province Hotspot Ranking")
    ax.set_xlabel("Final Hotspot Score")
    ax.set_ylabel("")
    ax.set_xlim(0, 110)
    ax.grid(axis="x")
    ax.grid(axis="y", visible=False)
    ax.set_axisbelow(True)

    for spine in ["top", "right"]:
        ax.spines[spine].set_visible(False)

    annotate_bar_values(ax, ranking_sorted["final_hotspot_score"])
    fig.tight_layout()
    fig.savefig(VISUALS_DIR / "hotspot_ranking.png", bbox_inches="tight")
    plt.close(fig)


def generate_opportunity_risk_matrix(matrix: pd.DataFrame) -> None:
    """Create the 2x2 opportunity-risk scatter plot with province labels."""
    fig, ax = plt.subplots(figsize=(10.5, 7))

    quadrant_colors = {
        "High Opportunity / Low Risk": "#1F7A3E",
        "High Opportunity / High Risk": "#C2410C",
        "Moderate Opportunity / Low Risk": "#2563EB",
        "Low Priority / Watchlist": "#6B7280",
    }

    for quadrant, subset in matrix.groupby("matrix_quadrant"):
        ax.scatter(
            subset["risk_penalty"],
            subset["final_hotspot_score"],
            s=80,
            color=quadrant_colors.get(quadrant, "#6B7280"),
            label=quadrant,
            alpha=0.95,
        )

        for _, row in subset.iterrows():
            ax.annotate(
                row["province_name"],
                (row["risk_penalty"], row["final_hotspot_score"]),
                xytext=(5, 5),
                textcoords="offset points",
                fontsize=8.5,
            )

    ax.axvline(25, color="#9CA3AF", linewidth=1.2, linestyle="--")
    ax.axhline(70, color="#9CA3AF", linewidth=1.2, linestyle="--")
    ax.axhline(50, color="#D1D5DB", linewidth=1.0, linestyle=":")

    ax.text(13, 104, "High Opportunity / Low Risk", fontsize=9, color="#1F7A3E")
    ax.text(42, 104, "High Opportunity / High Risk", fontsize=9, color="#C2410C")
    ax.text(10, 53, "Moderate Opportunity / Low Risk", fontsize=9, color="#2563EB")
    ax.text(42, 12, "Low Priority / Watchlist", fontsize=9, color="#6B7280")

    ax.set_title("Opportunity-Risk Matrix")
    ax.set_xlabel("Risk Penalty")
    ax.set_ylabel("Final Hotspot Score")
    ax.set_xlim(0, max(75, matrix["risk_penalty"].max() + 5))
    ax.set_ylim(0, 110)
    ax.grid(True)
    ax.set_axisbelow(True)

    for spine in ["top", "right"]:
        ax.spines[spine].set_visible(False)

    ax.legend(loc="lower left", fontsize=8)
    fig.tight_layout()
    fig.savefig(VISUALS_DIR / "opportunity_risk_matrix.png", bbox_inches="tight")
    plt.close(fig)


def generate_score_decomposition(ranking: pd.DataFrame) -> None:
    """Create a grouped bar chart for score components by province."""
    ranking_sorted = ranking.sort_values("final_hotspot_score", ascending=False)
    provinces = ranking_sorted["province_name"]
    x_positions = range(len(provinces))
    bar_width = 0.2

    fig, ax = plt.subplots(figsize=(13, 7))

    ax.bar(
        [x - 1.5 * bar_width for x in x_positions],
        ranking_sorted["infrastructure_momentum_score"],
        width=bar_width,
        color="#1F5A91",
        label="Infrastructure",
    )
    ax.bar(
        [x - 0.5 * bar_width for x in x_positions],
        ranking_sorted["demand_conversion_score"],
        width=bar_width,
        color="#1F7A3E",
        label="Demand conversion",
    )
    ax.bar(
        [x + 0.5 * bar_width for x in x_positions],
        ranking_sorted["economic_pull_score"],
        width=bar_width,
        color="#D97706",
        label="Economic pull",
    )
    ax.bar(
        [x + 1.5 * bar_width for x in x_positions],
        ranking_sorted["risk_penalty"],
        width=bar_width,
        color="#B42318",
        label="Risk penalty",
    )

    ax.set_title("Score Decomposition by Province")
    ax.set_ylabel("Score")
    ax.set_xlabel("")
    ax.set_ylim(0, 110)
    ax.set_xticks(list(x_positions))
    ax.set_xticklabels(provinces, rotation=35, ha="right")
    ax.grid(axis="y")
    ax.grid(axis="x", visible=False)
    ax.set_axisbelow(True)

    for spine in ["top", "right"]:
        ax.spines[spine].set_visible(False)

    ax.legend(ncol=4, loc="upper center", bbox_to_anchor=(0.5, 1.03))
    fig.tight_layout()
    fig.savefig(VISUALS_DIR / "score_decomposition.png", bbox_inches="tight")
    plt.close(fig)


def main() -> None:
    """Generate all static visual outputs."""
    VISUALS_DIR.mkdir(exist_ok=True)
    style_matplotlib()
    ranking, matrix = load_data()
    generate_hotspot_ranking(ranking)
    generate_opportunity_risk_matrix(matrix)
    generate_score_decomposition(ranking)
    print("Generated visuals in: visuals/")


if __name__ == "__main__":
    main()
