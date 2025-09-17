# Retail Demand Forecasting: A dbt Feature Engineering Pipeline

This project demonstrates an end-to-end dbt pipeline designed for time-series feature engineering. It ingests raw e-commerce sales data and transforms it into a powerful, analytics-ready fact table that can be used to train a demand forecasting model.

The core of this project is to showcase advanced dbt and SQL techniques for preparing time-series data, a critical step in any forecasting initiative.

### Business Case: The UrbanRide Essentials Challenge

UrbanRide Essentials, a fictional e-commerce retailer, struggles with reactive inventory management. This leads to frequent stockouts of popular products during peak season and costly overstocking during the off-season. The goal of this project is to build the data foundation needed to move from simple historical averages to accurate, data-driven demand forecasting.

---

### Tech Stack

*   **Data Transformation:** dbt (Data Build Tool)
*   **Data Warehouse:** PostgreSQL
*   **dbt Packages:** `dbt_date`, `dbt_expectations`
*   **Version Control:** Git / GitHub

---

### Key Features Engineered

The final model, `fct_daily_product_sales`, enriches the daily sales data with the following features, partitioned by `product_id`:

*   **Lag Features:** Sales data from previous time periods, crucial for autoregressive models.
    *   `sales_lag_1_day`
    *   `sales_lag_7_days` (same day last week)
    *   `sales_lag_1_year` (same day last year)
*   **Rolling Window Features:** Moving averages and sums to smooth out noise and identify trends.
    *   `sales_rolling_avg_7_days` / `sales_rolling_sum_7_days`
    *   `sales_rolling_avg_28_days` / `sales_rolling_sum_28_days`
*   **Event Tracking:** A flag for marketing promotions or holidays (`event_name`) to model their impact on sales.

---

### Project Structure & dbt Best Practices

This project follows a layered modeling approach to ensure modularity, reusability, and clarity.

*   **`models/staging`**: Cleans, renames, and recasts columns from the raw seeded data. Each source has its own staging model.
*   **`models/intermediate`**: Performs more complex, single-purpose transformations. This includes aggregating transactional data to a daily level and creating a complete date-spine to ensure no gaps in our time series.
*   **`models/marts`**: The final, analytics-ready output layer. `fct_daily_product_sales` is created here, joining all the intermediate models and applying the window functions to engineer the final features.
*   **Testing & Documentation**: The project is fully documented and tested using `.yml` files. Tests include checking for uniqueness, non-negative values, and referential integrity.

---

### How to Run This Project

1.  **Prerequisites:**
    *   Install dbt Core.
    *   Have access to a PostgreSQL database.

2.  **Clone the repository:**
    ```
    git clone [your-repo-url]
    cd [your-repo-name]
    ```

3.  **Set up your dbt profile:**
    Configure your `~/.dbt/profiles.yml` file to connect to your PostgreSQL database.

4.  **Install dbt packages:**
    ```
    dbt deps
    ```

5.  **Load the raw data:**
    This project uses CSV files as raw data sources. Load them into your `raw_data` schema by running:
    ```
    dbt seed
    ```

6.  **Build the project:**
    Run all models and execute all tests.
    ```
    dbt build
    ```

7.  **Explore the documentation:**
    Generate and serve the documentation site to explore the model lineage and descriptions.
    ```
    dbt docs generate
    dbt docs serve
    ```

---

### Data Lineage Graph
![Data Lineage Graph](images/image.png)

### Database
![Database](images/image1.png)
