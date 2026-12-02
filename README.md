# Sales and Return Project

here are two objectives of this project
 
1. To find out total revenue generated year over year and breaking them down into Geo-location and at product levels. This helps to improve or expand business via addressing product demand and supply.  
 
2. To find out total refund amount year over year and breaking this into gender and geo-location level. This may help to develop or adopt strategies and policies reducing the risk of return and better understanding of customer behaviour

To address this, I built a one big table that contains all the information related to sales and returns respectively by modelling available data. Databricks is used for data storage and computing and DBT is used for transformation and data modelling using industry standard medallion architecture of bronze, silver and gold layers.
 
What I have learned from this project:
- Create a Catalog, Schema and Tables and import datasource files into Databricks
-  Create virtual environment in VS Code and install the require packages using UV python package manager
- Connect DBT and Databricks using dbt-databricks adapter
-  Developing the project using different files dbt_project.yml, profile.yml, properties.yml to describe resources and materialized data either in view, table and incremental order
- Developing different models inside models folder
- Handling slow changing dimension inside snapshot
- Performing generic and singularity data test inside tests folder
- Developing lookup files inside seeds folder
- Developing macros and using them in the different layers of data transformation
- Analysing data inside analyses folder
- Develop reports using AI/BI Databricks dashboard tool and used Genie for this
- Viewing lineage and documents in DBT
- Pushing and tracking all the files into github by creating repository in GIT HU

Databricks report links
https://lnkd.in/gDJ3Wmui

A dbt project for Sales-and-Return Analysis built on Databricks. It models sales and returns data through a medallion architecture (bronze → silver → gold) using dbt-core and the dbt-databricks adapter.

## Project structure

```
dbt-tutorial/
├── pyproject.toml            # Python project config (dbt-core, dbt-databricks)
├── requirement.txt           # Pinned Python dependencies
├── main.py                   # Entry point script
├── .gitignore                # Git ignore rules
├── .python-version           # Python version pin
├── bishnu_dbt_tutorial/      # dbt project
│   ├── dbt_project.yml       # dbt project configuration
│   ├── models/
│   │   ├── source/sources.yml        # Source table definitions
│   │   ├── bronze/                   # Raw source tables (materialized: table)
│   │   ├── silver/                   # Cleaned/enriched views (materialized: view)
│   │   └── gold/                     # Aggregated analytics tables (materialized: table)
│   ├── macros/                 # Custom dbt macros
│   ├── analyses/               # Ad-hoc analysis SQL files
│   ├── tests/                  # Data tests (generic + singular)
│   ├── seeds/                  # Seed CSV files (gitignored)
│   ├── snapshots/              # Snapshot configs
│   └── README.md               # dbt starter README
```

## Medallion layers

| Layer | Materialization | Purpose |
|-------|----------------|---------|
| **bronze** | `table` | Raw source tables loaded from Databricks |
| **silver** | `view` | Cleaned, typed, and conformed dimensions and facts |
| **gold** | `table` | Aggregated analytics-ready tables (e.g. `gold_sales_info`, `gold_returns_info`) |

## Sources

Defined in `bishnu_dbt_tutorial/models/source/sources.yml` under the `source` source (database `dbt_tutorial_dev`, schema `source`):

- `fact_sales`
- `fact_returns`
- `dim_customer`
- `dim_product`
- `dim_date`
- `dim_store`

## Gold models

- `gold_sales_info` — Sales aggregated by payment method, gender, loyalty tier, date, store, and product with metrics such as total sales quantity, gross/discount/net amount, and sales discount pct.
- `gold_returns_info` — Returns aggregation mirroring the sales gold model.

## Prerequisites

- Python >= 3.14
- A Databricks cluster/warehouse and a personal access token
- `dbt-core` and `dbt-databricks` installed

## Installation

```bash
# Clone the repo
git clone https://github.com/bishnupaudel/dbt-databricks-sales-return-analysis.git
cd dbt-databricks-sales-return-analysis

# Create and activate a virtual environment
python -m venv .venv
# Windows
.venv\Scripts\Activate.ps1
# macOS/Linux
source .venv/bin/activate

# Install dependencies
pip install -r requirement.txt
# or
pip install -e .
```

## Configure dbt profile

Create `profiles.yml` (gitignored — never commit) at `~/.dbt/profiles.yml` or in the project root:

```yaml
bishnu_dbt_tutorial:
  target: dev
  outputs:
    dev:
      type: databricks
      catalog: dbt_tutorial_dev
      schema: source
      host: <your-databricks-host>.cloud.databricks.com
      http_path: /sql/1.0/warehouses/<warehouse-id>
      token: <your-personal-access-token>
```

## Usage

```bash
# Run all models
dbt run

# Run tests
dbt test

# Run a specific model
dbt run --select gold_sales_info

# Build everything (run + test + snapshots + seeds)
dbt build

# Clean generated artifacts
dbt clean
```

Run from the dbt project directory:

```bash
cd bishnu_dbt_tutorial
dbt run
```

## Python entry point

```bash
python main.py
```

## License

MIT
