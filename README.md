# RetailFlow — Retail Data Engineering Pipeline

**An end-to-end retail ELT pipeline built using PySpark, Databricks Delta Lake, and dbt.**

RetailFlow is a data engineering project designed to ingest, validate, transform, and organize retail data into analytics-ready datasets.

The pipeline processes nine retail datasets covering customers, orders, order items, products, payments, shipments, returns, customer reviews, and marketing campaigns.

It uses PySpark for data ingestion and validation, Databricks Delta Lake for reliable raw data storage and MERGE operations, and dbt for modular SQL transformations across staging, intermediate, and analytical mart layers.

The project also implements incremental processing and dbt snapshots to maintain historical versions of selected business entities.

## Project Objectives

- Build a structured ELT pipeline for multiple retail datasets.
- Implement reliable ingestion using PySpark and Delta Lake MERGE.
- Handle duplicate records, invalid data, and conflicting updates through validation and quarantine mechanisms.
- Develop modular and reusable dbt transformation layers.
- Create analytical fact and dimension models while preserving their intended data grain.
- Implement incremental processing to handle new and updated records.
- Maintain historical customer and product information using dbt snapshots and SCD Type 2.
- Produce analytics-ready datasets for downstream reporting and analysis.

---

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Ingestion logic and processing support |
| PySpark | Distributed data processing, validation, deduplication, and ingestion |
| Databricks | Environment for executing PySpark notebooks and managing data |
| Delta Lake | Raw data storage and MERGE-based insert/update operations |
| SQL | Data transformation and analytical query development |
| dbt | Modular transformations, data testing, and snapshot management |
| Git & GitHub | Version control and project repository management |
| uv | Python project and dependency management |

### Core Technologies

- **PySpark + Databricks:** Handles ingestion and validation of the nine retail source datasets.
- **Delta Lake:** Provides reliable raw-layer storage and supports MERGE operations for processing new and updated records.
- **dbt:** Organizes transformations into staging, intermediate, and mart layers, with incremental models and historical snapshots.
- **GitHub:** Maintains the project's source code and development history.

---

## Architecture

```mermaid
flowchart TB

    subgraph SOURCE["01 · SOURCE DATA"]
        CSV["9 Retail CSV Datasets"]
    end

    subgraph DBX["02 · DATABRICKS WORKSPACE"]
        NB["PySpark Ingestion Notebook"]
        VALIDATE["Schema Handling & Data Validation"]
        DEDUP["Deduplication & SHA-256 Record Hashing"]
        QUAR["Quarantine Invalid / Conflicting Records"]

        CSV --> NB
        NB --> VALIDATE
        VALIDATE --> DEDUP
        VALIDATE --> QUAR
    end

    subgraph DELTA["03 · DATABRICKS DELTA LAKE"]
        RAW[("Raw Layer<br/>Delta Tables")]
        MERGE["Delta MERGE<br/>Insert & Update"]
        QUAR_TABLE[("Quarantine Tables")]

        DEDUP --> MERGE
        MERGE --> RAW
        QUAR --> QUAR_TABLE
    end

    subgraph DBT["04 · DBT TRANSFORMATION PROJECT"]
        DBT_REPO["GitHub / Local dbt Project"]

        STG["Staging Models<br/>Source Cleanup & Standardization"]
        INT["Intermediate Models<br/>Business Logic & Enrichment"]

        subgraph MARTS["ANALYTICAL MARTS"]
            FACTS["4 Transactional Fact Tables<br/>Orders · Order Items<br/>Returns · Customer Reviews"]

            CAMPAIGN["1 Campaign Performance Fact Table<br/>Marketing Campaigns"]

            DIMS["2 Dimension Tables<br/>Customers · Products"]
        end

        DBT_REPO -. "Model definitions & execution" .-> STG

        STG --> INT
        INT --> FACTS

        STG -. "Model dependencies defined by dbt ref()" .-> MARTS
    end

    RAW --> STG

    subgraph HISTORY["05 · HISTORICAL DATA"]
        SNAP["dbt Snapshots"]
        CUSTOMER["Customer History"]
        PRODUCT["Product History"]

        STG --> SNAP
        SNAP --> CUSTOMER
        SNAP --> PRODUCT
    end

    subgraph CONSUMPTION["06 · ANALYTICS"]
        ANALYTICS["Analytics & BI Consumption"]
    end

    FACTS --> ANALYTICS
    CAMPAIGN --> ANALYTICS
    DIMS --> ANALYTICS

    classDef source fill:#dbeafe,stroke:#2563eb,color:#172554
    classDef process fill:#e0f2fe,stroke:#0284c7,color:#0c4a6e
    classDef storage fill:#dcfce7,stroke:#16a34a,color:#14532d
    classDef history fill:#f3e8ff,stroke:#9333ea,color:#581c87
    classDef output fill:#fef3c7,stroke:#d97706,color:#78350f

    class CSV source
    class NB,VALIDATE,DEDUP,MERGE,STG,INT process
    class RAW,QUAR_TABLE storage
    class SNAP,CUSTOMER,PRODUCT history
    class FACTS,CAMPAIGN,DIMS,ANALYTICS output
```

**Architecture note:** The dbt project defines the actual model dependencies through `source()` and `ref()`. The diagram illustrates the logical transformation layers; individual model dependencies are determined by the dbt project.

---

## Data Ingestion & Raw Layer

### Source Datasets

RetailFlow processes nine retail datasets:

| Dataset | Description |
|---|---|
| Customers | Customer profiles and demographic information |
| Orders | Order transactions and order-level details |
| Order Items | Individual products purchased within orders |
| Products | Product catalog and inventory information |
| Payments | Payment transactions and payment statuses |
| Shipments | Shipment and delivery information |
| Returns | Product return transactions |
| Customer Reviews | Customer feedback and product ratings |
| Marketing Campaigns | Campaign performance and marketing metrics |

### PySpark Ingestion

The ingestion process is implemented using a PySpark notebook in the Databricks Workspace.

The notebook performs:

- Schema handling and data type normalization.
- Business key validation.
- Duplicate detection and resolution.
- SHA-256 record hash generation for change detection.
- Quarantine of invalid records and conflicting duplicates.
- Delta MERGE operations to insert new records and update existing records.

### Raw Layer — Delta Lake

Validated source records are stored as Delta tables in the `retailflow_dev.raw` schema.

Technical metadata maintained during ingestion includes:

| Column | Purpose |
|---|---|
| `_ingested_at` | Records when the data was ingested |
| `_batch_id` | Identifies the ingestion batch |
| `_source_file` | Identifies the originating source file |
| `_record_hash` | Stores the deterministic SHA-256 hash of the business record |

The ingestion process uses Delta MERGE operations to support insert and update processing while avoiding repeated insertion of existing business keys.

Invalid records and conflicting duplicates are routed to a separate quarantine schema for inspection rather than being silently discarded.

---

## dbt Transformation Layers

RetailFlow uses dbt to transform raw Delta tables into structured, analytics-ready datasets through three logical layers.

### 1. Staging Layer

**Purpose:** Clean, standardize, and prepare raw source data for downstream transformations.

The staging layer contains nine models, one for each source dataset:

- `stg_customers`
- `stg_orders`
- `stg_order_items`
- `stg_products`
- `stg_payments`
- `stg_shipments`
- `stg_returns`
- `stg_customer_reviews`
- `stg_marketing_campaigns`

Key responsibilities:

- Standardizing column names and data types.
- Applying source-level transformations.
- Preserving meaningful NULL values.
- Preparing consistent source models for downstream processing.

### 2. Intermediate Layer

**Purpose:** Apply business logic and enrich transactional records while preserving their original data grain.

The intermediate layer contains four enrichment models:

- `int_orders_enriched`
- `int_order_items_enriched`
- `int_order_returns_enriched`
- `int_customer_reviews_enriched`

Key responsibilities:

- Combining related staging models through joins.
- Enriching transactional records with customer, product, and order context.
- Preserving the intended grain of each model.
- Avoiding unnecessary duplication and fan-out during joins.

### 3. Marts Layer

**Purpose:** Organize transformed data into analytical fact and dimension models for downstream consumption.

The marts layer contains seven models.

**Transactional Fact Tables**

| Model | Grain |
|---|---|
| `fct_orders` | One row per order |
| `fct_order_items` | One row per order item |
| `fct_returns` | One row per return |
| `fct_customer_reviews` | One row per customer review |

**Campaign Performance Fact Table**

| Model | Grain |
|---|---|
| `fct_marketing_campaigns` | One row per marketing campaign |

This model contains campaign-level performance measures such as impressions, clicks, conversions, campaign cost, and revenue generated.

**Dimension Tables**

| Model | Grain |
|---|---|
| `dim_customers` | One row per customer |
| `dim_products` | One row per product |

The transactional fact tables capture business events, the campaign performance fact table summarizes campaign-level measures, and the dimension tables provide descriptive context for analytical queries.

### Transformation Strategy

The dbt project uses:

- Modular SQL models organized by transformation layer.
- `source()` and `ref()` for explicit model dependencies.
- YAML-based model documentation and testing.
- Incremental MERGE materialization for selected fact models.
- Table materialization for current-state dimensions and marketing campaign facts.

---

## Incremental Processing

RetailFlow implements incremental processing to efficiently handle new and updated records without rebuilding the entire analytical fact tables during every execution.

### Raw Layer — Delta MERGE

At the ingestion level, PySpark uses Delta MERGE operations to maintain current-state records.

- New business keys are inserted.
- Existing records are updated when valid newer source versions arrive.
- Unchanged records are not unnecessarily rewritten.
- Duplicate and conflicting records are handled through validation and quarantine.

### dbt Incremental Models

Four analytical fact models use dbt incremental materialization with the MERGE strategy:

- `fct_orders`
- `fct_order_items`
- `fct_returns`
- `fct_customer_reviews`

Their configurations use:

- A defined `unique_key` to identify records.
- `incremental_strategy='merge'` to insert and update records.
- `effective_updated_at` to identify records requiring reprocessing.
- A three-day lookback window to capture recent changes and related updates.
- `on_schema_change='sync_all_columns'` to synchronize model schema changes.

### Change Detection Strategy

The source datasets maintain business update timestamps for each entity. These timestamps help identify when source records have changed.

The ingestion process also generates deterministic SHA-256 record hashes from business payload columns, excluding technical metadata.

For dbt incremental models, `effective_updated_at` combines relevant source update timestamps to identify records requiring reprocessing.

### Why Incremental Processing?

- Avoids unnecessary full-table rebuilds.
- Supports new records and updates.
- Reduces repeated transformation work.
- Helps maintain consistency between related analytical models.
- Supports more efficient pipeline execution as datasets grow.

**Design consideration:** The current three-day lookback is a bounded change-detection strategy. Updates arriving with timestamps older than the lookback window may require a separate reconciliation or full-refresh process.

---

## Historical Data Management — dbt Snapshots

RetailFlow implements dbt snapshots to maintain historical versions of selected business entities using Slowly Changing Dimension Type 2 (SCD Type 2).

Unlike the current-state raw tables and dimensions, snapshots preserve previous versions of records when tracked source attributes change.

### Snapshot Models

Two timestamp-based snapshots are implemented:

| Snapshot | Source Model | Unique Key | Update Timestamp |
|---|---|---|---|
| `customers_snapshot` | `stg_customers` | `customer_id` | `customer_updated_at` |
| `products_snapshot` | `stg_products` | `product_id` | `product_updated_at` |

### Snapshot Strategy

Both snapshots use dbt's timestamp strategy.

- `unique_key` identifies each customer or product.
- `updated_at` detects changes using the corresponding source update timestamp.
- Existing versions are preserved when tracked records change.
- New versions are created for updated records.
- Unchanged records do not generate unnecessary historical versions.

### Historical Metadata

dbt automatically maintains the following metadata columns:

| Column | Purpose |
|---|---|
| `dbt_scd_id` | Unique identifier for a snapshot version |
| `dbt_updated_at` | Source update timestamp used for change detection |
| `dbt_valid_from` | Start of the version's validity period |
| `dbt_valid_to` | End of the version's validity period; NULL indicates the current version |

### Why Snapshots?

- Preserve historical customer profile changes.
- Track changes in product attributes such as price, cost, category, and inventory.
- Support historical analysis rather than relying exclusively on current-state records.
- Enable analysis of how business entities evolved over time.

**Execution note:** Snapshots are executed after the staging models have been refreshed. They capture the source state observed during each snapshot execution, so multiple changes occurring between executions may not produce separate historical versions.

---

## Data Quality, Testing & Validation

RetailFlow incorporates data quality checks across ingestion and transformation layers to improve data reliability and prevent invalid records from silently entering analytical datasets.

### 1. PySpark Ingestion Validation

The ingestion process performs validation before records are merged into raw Delta tables.

Key checks include:

- Business key validation.
- Duplicate record detection and resolution.
- Conflicting duplicate identification.
- Source update timestamp validation.
- Deterministic SHA-256 record hash generation.
- Quarantine of invalid or conflicting records.

### 2. dbt Data Testing

dbt tests are used to validate the structural and relational integrity of transformed datasets.

Key validation areas include:

- Uniqueness of business and surrogate keys where applicable.
- Non-null constraints on required identifiers.
- Referential integrity between related models.
- Accepted values for categorical fields where defined.
- Custom SQL assertions for business rules.

### 3. Grain and Relationship Validation

Special attention is given to preserving the intended grain of each model.

Examples include:

- One row per `order_id` in `fct_orders`.
- One row per `order_item_id` in `fct_order_items`.
- One row per `return_id` in `fct_returns`.
- One row per `review_id` in `fct_customer_reviews`.
- One row per `customer_id` in `dim_customers`.
- One row per `product_id` in `dim_products`.
- One row per `campaign_id` in `fct_marketing_campaigns`.

Join relationships are also validated to identify unexpected row multiplication, duplicate records, and orphaned references.

### 4. Incremental and Snapshot Validation

Additional scenario-based testing was performed to verify:

- Idempotent ingestion across repeated executions.
- Correct handling of new and updated source records.
- Incremental MERGE behaviour in analytical fact models.
- Preservation of historical versions through dbt snapshots.
- No unnecessary new snapshot versions for unchanged records.

### 5. Custom Data Quality Tests

Custom SQL assertions are maintained in the dbt `tests/` directory for business-specific validation rules.

For example, `assert_valid_delivery_days.sql` validates delivery-day calculations against the expected business logic.

These checks help identify data quality issues before they affect downstream analytics.

---

## Project Structure

The project separates dbt transformation code, Python project configuration, and Databricks-based ingestion execution.

```text
retail-databricks-pipeline/
│
├── analytics/
│   ├── analyses/
│   ├── macros/
│   ├── models/
│   │   ├── staging/
│   │   ├── intermediate/
│   │   ├── marts/
│   │   └── sources.yml
│   │
│   ├── snapshots/
│   │   ├── customers_snapshot.yml
│   │   └── products_snapshot.yml
│   │
│   ├── tests/
│   └── dbt_project.yml
│
├── src/
│   └── retail_databricks_pipeline/
│       └── __init__.py
│
├── .gitignore
├── .python-version
├── pyproject.toml
├── uv.lock
└── README.md
```

**Note:** The PySpark ingestion notebook is maintained and executed separately in the Databricks Workspace. It is not part of the local repository structure shown above.

### Databricks Workspace

The PySpark ingestion notebook is maintained and executed directly in the Databricks Workspace rather than inside the local VS Code repository.

It handles source ingestion, validation, duplicate resolution, quarantine, technical metadata generation, and Delta MERGE operations.

### Repository Organization

- `analytics/models/staging/` — Source-level cleaning and standardization.
- `analytics/models/intermediate/` — Business logic and data enrichment.
- `analytics/models/marts/` — Analytical fact and dimension models.
- `analytics/snapshots/` — Customer and product historical snapshots.
- `analytics/tests/` — Custom SQL data quality assertions.
- `analytics/macros/` — Reusable dbt macros.
- `src/` — Python package source directory.
- `pyproject.toml` and `uv.lock` — Python project and dependency configuration.

---

## Setup and Execution

Follow the steps below to configure the local dbt project and connect it to Databricks.

### Prerequisites

- Python
- `uv` package manager
- Git
- A Databricks Workspace
- Databricks SQL Warehouse or another supported SQL execution endpoint
- Appropriate Unity Catalog permissions

### 1. Clone the Repository

```bash
git clone <your-github-repository-url>
cd retail-databricks-pipeline
```

### 2. Set Up the Python Environment

Install the project dependencies using `uv`:

```bash
uv sync
```

Activate the virtual environment:

**Windows PowerShell**

```powershell
.venv\Scripts\Activate.ps1
```

### 3. Configure Databricks Connectivity

Configure the Databricks connection required by the dbt project.

The connection profile is named `retailflow`.

Configure the required workspace host, authentication method, HTTP path, catalog, and target schema using your local dbt profile configuration.

Do not commit access tokens, passwords, or other credentials to GitHub.

### 4. Validate the dbt Project

Navigate to the dbt project directory:

```bash
cd analytics
```

Check the dbt connection:

```bash
dbt debug
```

Parse the project:

```bash
dbt parse
```

### 5. Execute dbt Models and Snapshots

Execute the pipeline in the following order.

**Step 1 — Build staging models**

```bash
dbt build --select path:models/staging
```

**Step 2 — Execute historical snapshots**

```bash
dbt snapshot
```

**Step 3 — Build intermediate models**

```bash
dbt build --select path:models/intermediate
```

**Step 4 — Build analytical marts**

```bash
dbt build --select path:models/marts
```

Alternatively, execute the complete dbt model build:

```bash
dbt build
```

The snapshot command is separate from `dbt build` and should be executed after staging has been refreshed.

### 6. Execute Databricks Ingestion

The PySpark ingestion notebook is executed separately from the Databricks Workspace.

It reads the source CSV datasets, performs validation and deduplication, routes invalid or conflicting records to quarantine, and uses Delta MERGE to maintain the raw tables.

The ingestion process should run before dbt transformations so downstream models consume the latest available raw data.

---

## Orchestration and Execution Workflow

### Current Execution Workflow

RetailFlow currently follows a manually triggered ELT execution workflow across Databricks and dbt.

The execution sequence is:

1. **PySpark Ingestion:** Execute the ingestion notebook in the Databricks Workspace.
2. **Raw Data Loading:** Validate incoming records, resolve duplicates, quarantine invalid or conflicting records, and MERGE valid records into Delta raw tables.
3. **Staging Transformations:** Execute dbt staging models to standardize raw source data.
4. **Historical Snapshots:** Execute dbt snapshots after staging data has been refreshed to preserve customer and product history.
5. **Intermediate Transformations:** Execute intermediate models to apply business logic and enrich transactional records.
6. **Analytical Marts:** Execute fact and dimension models to create analytics-ready datasets.

### Future Enhancement — Automated Orchestration

Automated orchestration using Databricks Jobs is a planned enhancement.

The proposed workflow will coordinate the ingestion notebook, dbt transformations, and snapshot execution through task dependencies.

Potential improvements include:

- Scheduled pipeline execution.
- Dependency-based task execution.
- Automatic failure detection and notifications.
- Centralized monitoring of pipeline runs.
- Reduced manual intervention.

---

## Analytics and BI Consumption

RetailFlow produces seven analytical models designed to support downstream retail reporting and business analysis.

### Analytical Data Models

| Model | Analytical Purpose |
|---|---|
| `fct_orders` | Order volume, order status, revenue, and payment analysis |
| `fct_order_items` | Product-level sales, quantities, and order-item analysis |
| `fct_returns` | Return volumes, refund amounts, and return status analysis |
| `fct_customer_reviews` | Customer ratings, review trends, and sentiment analysis |
| `fct_marketing_campaigns` | Campaign reach, engagement, conversions, costs, and reported ROI |
| `dim_customers` | Customer segmentation, demographics, loyalty, and profile analysis |
| `dim_products` | Product categories, pricing, margins, ratings, and inventory analysis |

### Potential Business Insights

These models can support analysis of:

- **Sales Performance:** Track order trends, sales amounts, and product performance.
- **Customer Analytics:** Understand customer segments, loyalty patterns, and purchasing behaviour.
- **Product Analytics:** Compare product performance, pricing, margins, and inventory.
- **Returns Analysis:** Identify return patterns, refund amounts, and product-related issues.
- **Customer Experience:** Analyze ratings and review sentiment over time.
- **Marketing Performance:** Evaluate campaign engagement, conversion rates, acquisition costs, and reported ROI.

### Downstream Consumption

The analytical marts are structured for consumption by SQL queries and business intelligence tools.

They can serve as a foundation for future integration with Power BI or other reporting platforms.

*Note: BI tool integration and dashboard development are potential extensions of the project, not currently implemented components.*