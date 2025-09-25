# Real-time Data Streaming: From Kafka to Cassandra with Spark

An End-to-End Data Engineering Project demonstrating a high-throughput, real-time data pipeline. 
This project captures simulated user data, processes it on the fly, and stores it in a scalable NoSQL database, ready for real-time analytics.

---
## ✨  Key Highlights & Unique Value Proposition

*   **Real-time Data Processing:** Process data at the point of ingestion. Master the Velocity of Big Data, moving beyond traditional ETL.
*   **Modern Streaming Stack:** Gain hands-on experience integrating industry-standard tools for streaming data pipelines: Apache Kafka, Spark Streaming, and Cassandra.
*   **High-Throughput & Scalable:** Engineered to handle massive data volumes and scale seamlessly with demand.
*   **Stream Processing Workflow:**
    *   **Ingest (Kafka):** A Kafka producer generates and sends user data to a topic, acting as a durable, distributed message queue that decouples the data source from the processing engine.
    *   **Process (Spark Streaming):** A Spark job consumes the data from Kafka in micro-batches, performs cleaning, schema enforcement, and transformation in memory.
    *   **Store (Cassandra):** The processed, structured data is loaded into a Cassandra database, a NoSQL database optimized for the extremely high write throughput required by streaming applications.
*   **Fully Containerized with Docker:** The entire ecosystem is managed via Docker Compose, enabling easy setup, portability, and isolated development environments.

---
## 🚀 Project Overview
This pipeline automates the process of:

- **Generating** a continuous stream of random user data using a Python script.
- **Ingesting** this data stream into Apache Kafka, which acts as a reliable message broker.
- **Processing** the data in real-time using Apache Spark Streaming for transformations.
- **Storing** the cleaned and structured data into an Apache Cassandra database.
- **Containerizing** the entire stack (Kafka, Zookeeper, Spark, Cassandra) using Docker Compose for seamless deployment and management.

---

## 🏗️ Architecture
![Architecture](Architecture.png) 
*   **Apache Aiflow:** Powerfull workflow orchestrator managing DAGs for data ingestion and triggering transformation steps.
*   **Apache Kafka:** The central nervous system of the pipeline, acting as a distributed, fault-tolerant message broker for ingesting high-volume data streams.
*   **Apache Spark Streaming:** The real-time processing engine. It reads data from Kafka in near real-time, applies transformations, and prepares it for storage.
*   **Apache Cassandra:** A highly scalable, distributed NoSQL database chosen for its excellent write performance and linear scalability, making it ideal for storing data from a continuous stream.
*   **Docker & Docker Compose:** Containerizes all components, ensuring a consistent environment, simplifying dependencies, and making the entire application portable and easy to run.

---

## 🛠️ Setup & Usage Guide
### Prerequisites
 * [Docker Desktop](https://www.docker.com/products/docker-desktop/)
 * [Git](https://git-scm.com/)

