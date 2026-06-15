# Retail Customer Segmentation & E-Commerce Analytics Dashboard

## Overview

This project analyzes customer behavior, product performance, and sales trends using the Olist Brazilian E-Commerce dataset. The objective was to transform raw transactional data into meaningful business insights through SQL, customer segmentation, and interactive Power BI dashboards.

The project follows an end-to-end analytics workflow:

* Data Cleaning and Preparation
* SQL Business Analysis 
* RFM Customer Segmentation
* Relational Data Modelling
* Power BI Dashboard Development

## Business Problem

E-commerce businesses generate large volumes of transactional data, making it difficult to identify revenue drivers, customer behavior patterns, and product performance trends.

This project helps answer key business questions such as:

* How is revenue performing over time?
* Which states generate the highest revenue?
* Which product categories drive sales and orders?
* How are customers distributed across value segments?
* What is the repeat customer rate?
* Which payment methods are preferred by customers?

## Dataset

**Source:** Olist Brazilian E-Commerce Public Dataset

The dataset contains information related to:

* Customers
* Orders
* Order Items
* Products
* Payments
* Reviews

**Time Period:** 2016 – 2018

## Data Modeling

The raw data was transformed into a normalized relational model.

## SQL Analysis

Business analytics were performed using Microsoft SQL Server.

### Revenue Analysis

* Total Revenue
* Monthly Revenue Trend
* Revenue by State
* Average Order Value (AOV)

### Product Analysis

* Top Product Categories by Revenue
* Most Ordered Categories
* Category Performance Analysis

### Customer Analysis

* Total Customers
* Repeat Customer Analysis
* Customer Distribution by State

## RFM Customer Segmentation

RFM (Recency, Frequency, Monetary) analysis was used to classify customers based on purchasing behavior.

### Metrics

**Recency**

* Days since the customer's most recent purchase.

**Frequency**

* Total number of orders placed by the customer.

**Monetary**

* Total spending by the customer.

### Customer Segments

* Champions
* Loyal Customers
* Big Spenders
* Regular Customers
* At Risk Customers

RFM scores were generated using SQL window functions and NTILE scoring.

## Power BI Dashboard

The dashboard consists of three interactive pages.

### 1. Executive Overview

Provides a high-level view of business performance.

#### KPIs

* Total Revenue
* Total Orders
* Total Customers
* Average Order Value
* Average Review Score

#### Visuals

* Revenue Trend
* Top 10 States by Revenue

#### Filters

* Year
* Customer State
* Product Category
* Payment Type

### 2. Product Analytics

Provides insights into product category performance.

#### Visuals

* Top 10 Categories by Revenue
* Top 10 Categories by Orders
* Top Categories by Average Order Value
* Category Performance Summary

#### Filters

* Product Category
* Payment Type
* Year

### 3. Customer Analytics

Provides insights into customer behavior and segmentation.

#### KPIs

* Total Customers
* Segmented Customers
* Repeat Customer Rate

#### Visuals

* Customer Value Segments (RFM)
* Top 10 Customer States
* Customer Growth
* Payment Distribution

## Tools & Technologies

* SQL Server Management Studio 22(SSMS 22)
* Power BI
* DAX
* Power Query
* Python

## Key Insights

* Revenue exceeded **15.8 million** during the analyzed period.
* The state of **São Paulo (SP)** contributed the highest share of revenue and customers.
* A small number of product categories generated a significant portion of total revenue.
* Credit Card was the dominant payment method among customers.
* RFM analysis identified distinct customer groups, including Champions, Loyal Customers, and At-Risk Customers.
* Customer activity and revenue were concentrated among a subset of high-value customers.

