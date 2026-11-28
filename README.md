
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
            FACTS["4 Fact Tables<br/>Orders · Order Items<br/>Returns · Customer Reviews"]
            DIMS["3 Dimension Tables<br/>Customers · Products<br/>Marketing Campaigns"]
        end

        DBT_REPO -. "Model definitions & execution" .-> STG
        STG --> INT
        INT --> FACTS
        INT --> DIMS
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
    class FACTS,DIMS,ANALYTICS output
```
