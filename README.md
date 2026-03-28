# 🏡 Airbnb Data Engineering Project (AWS + dbt + Snowflake)

## 📌 Overview

This project demonstrates an end-to-end **Data Engineering pipeline** built on the Airbnb dataset using modern tools like AWS, Snowflake, and dbt.

The goal is to simulate a real-world analytics workflow:

* Ingest raw data
* Transform it into clean datasets
* Build business-ready models for analytics

---

## ⚙️ Tech Stack

* **Cloud Storage**: AWS S3
* **Data Warehouse**: Snowflake
* **Transformation Tool**: dbt (Data Build Tool)
* **Language**: SQL + Jinja
* **Version Control**: Git + GitHub

---

## 🏗️ Architecture

```
Raw Data (S3)
      ↓
Snowflake (Staging)
      ↓
dbt Transformations
      ↓
Bronze → Silver → Gold Layers
      ↓
Analytics / BI Ready Tables
```

---

## 📂 Project Structure

```
aws_dbt_snowflake_project/
│
├── models/
│   ├── bronze/      # Raw ingestion layer
│   ├── silver/      # Cleaned & transformed data
│   └── gold/        # Business-ready models (Fact & OBT)
│
├── snapshots/       # Slowly Changing Dimensions (SCD Type 2)
├── macros/          # Reusable SQL logic (Jinja macros)
├── tests/           # Data quality checks
├── analyses/        # Exploratory SQL scripts
│
├── dbt_project.yml  # dbt configuration
└── profiles.yml     # (ignored - contains credentials)
```

---

## 🔥 Key Features

* ✅ Layered architecture (Bronze → Silver → Gold)
* ✅ SCD Type 2 implementation using dbt snapshots
* ✅ Use of **ephemeral models** for optimized transformations
* ✅ Custom **Jinja macros** for reusable logic
* ✅ Data quality tests using dbt
* ✅ Modular and scalable design

---

## 📊 Data Modeling

* **Fact Table**: Aggregated booking-level metrics
* **OBT (One Big Table)**: Flattened dataset for analytics
* **Dimensions**: Listings, Hosts, Bookings

---

## 🚀 How to Run the Project

### 1. Install dbt

```
pip install dbt-snowflake
```

### 2. Configure Profile

Set up your `profiles.yml` locally (not included for security reasons)

### 3. Run dbt models

```
dbt run
```

### 4. Run tests

```
dbt test
```

---

## 📈 Learning Outcomes

Through this project, I gained hands-on experience in:

* Building scalable data pipelines
* Implementing modern data stack (AWS + Snowflake + dbt)
* Data modeling techniques (Fact, Dimensions, OBT)
* Writing modular and reusable SQL transformations
* Managing data workflows using Git

---

## 🔐 Note on Security

Sensitive files like `profiles.yml` are excluded using `.gitignore` to prevent credential exposure.

---

## 💡 Future Improvements

* Add orchestration using Apache Airflow
* Integrate BI tools like Power BI / Tableau
* Implement CI/CD for dbt
* Add data freshness & monitoring

---

## 👨‍💻 Author

**Aditesh Upadhyay**
Data Engineer | Web3 Enthusiast | IITian

---
