# Microsoft Fabric End-to-End Project — My Learning Journey

Hi, I am Jogeshwari Vadile, a Data Engineer working with Microsoft Fabric, Azure, Databricks and PySpark.
I forked this project to learn Microsoft Fabric end-to-end and I am adding my own notes and changes here.

## What I am learning
- Microsoft Fabric and OneLake basics
- Lakehouse and medallion architecture (Bronze / Silver / Gold)
- Data ingestion with Data Factory pipelines and Dataflows Gen2
- Transformations with PySpark notebooks
- Reporting with Power BI / Direct Lake

## My notes
### Day 1 — Fabric introduction
- What I learned: [write 3-4 lines in your own words]
- One thing I found confusing: [write it here]
- One question I can now answer in an interview: [write it here]

> Original project forked for learning. Credit to the original author.

---

# Microsoft Fabric — End-to-End Project

Structured learning material for Microsoft Fabric, following the Medallion architecture pattern.

## Course Structure

| Day | Topic | Folder |
|---|---|---|
| Day 1 | Fabric Introduction, OneLake, Pricing, Trial Setup | [day1-fabric-introduction](day1-fabric-introduction/) |

## How to Use

- **`day1notes.md`** — full conceptual notes with diagrams and explanations
- **`day1practice.py`** — hands-on Spark code (run inside a Fabric notebook)
- **`day1problems.md`** — practice problems to reinforce the concepts
- **`day1interview.md`** — interview questions with detailed answers

## Prerequisites

- A Microsoft work or school account (for Fabric trial)
- Activate the 60-day free Fabric trial at `https://app.fabric.microsoft.com`

## Architecture We Build

```
External Sources
      |
Bronze Lakehouse  →  Silver Lakehouse  →  Gold Warehouse / Lakehouse
  (raw ingestion)      (clean, typed)       (aggregated, serve layer)
                                                      |
                                              Power BI Reports
                                            (Direct Lake mode)
```
