# 🚀 Procedure: Loading Test Data into Azure Synapse

This guide provides a step-by-step walkthrough for loading the sample `sales_data.csv` into your **Dedicated SQL Pool** (`sqlpool01`).

---

## 📋 Prerequisites

Before you begin, ensure you have:
1.  **Azure CLI** installed and authenticated (`az login`).
2.  **Storage Blob Data Contributor** role on the storage account (`stsynapsegwcdev01`).
3.  **Synapse Administrator** or equivalent access to the workspace.
4.  The **Terraform configuration applied** (to ensure RBAC and firewall rules are in place).

---

## 🛠️ Step 1: Upload Data to Data Lake

We will use the provided shell script to upload the CSV file directly to the primary storage container.

1.  Open your terminal in the project root.
2.  Navigate to the `testdata` directory:
    ```bash
    cd testdata
    ```
3.  Make the script executable and run it:
    ```bash
    chmod +x upload_data.sh
    ./upload_data.sh
    ```

*This uploads the file to `https://stsynapsegwcdev01.dfs.core.windows.net/synapsefs/data/sales_data.csv`.*

---

## 📊 Step 2: Load Data into SQL Pool

1.  **Open Synapse Studio**:
    *   Navigate to the [Azure Portal](https://portal.azure.com).
    *   Find your Synapse Workspace `syn-gwc-dev-01`.
    *   Click **Open Synapse Studio**.
2.  **Execute SQL Script**:
    *   Go to the **Develop** hub (left sidebar).
    *   Click **+** > **SQL script**.
    *   In the **Connect to** dropdown, select `sqlpool01`.
    *   Open the file `testdata/load_data.sql` from this repository and copy its contents.
    *   Paste the SQL into the editor and click **Run**.

---

## ✅ Step 3: Verify the Load

The SQL script includes a verification query at the end. You should see a result set similar to this:

| OrderDate  | Region | Rep   | Item   | Units | UnitCost | Total  |
| :--------- | :----- | :---- | :----- | :---- | :------- | :----- |
| 2021-01-06 | East   | Jones | Pencil | 95    | 1.99     | 189.05 |
| ...        | ...    | ...   | ...    | ...   | ...      | ...    |

---

## 🔍 Troubleshooting

### Permission Errors
If `upload_data.sh` fails with a 403 error, verify that you have run `terraform apply` recently. The Terraform configuration includes role assignments that grant your identity the necessary "Storage Blob Data Contributor" role. Note that Azure RBAC changes can take a few minutes to propagate.

### Firewall Issues
If you cannot connect to the SQL Pool, ensure your client IP is allowed. The Terraform config includes an "AllowAll" rule (`0.0.0.0 - 255.255.255.255`) for development convenience, but you may want to restrict this in production.
