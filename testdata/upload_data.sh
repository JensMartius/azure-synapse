#!/bin/bash

# Configuration
STORAGE_ACCOUNT="stsynapsegwcdev01"
CONTAINER="synapsefs"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FILE_PATH="$SCRIPT_DIR/sales_data.csv"
DEST_PATH="data/sales_data.csv"

echo "--------------------------------------------------------"
echo "Azure Synapse Data Upload Utility"
echo "--------------------------------------------------------"

# Check if file exists
if [ ! -f "$FILE_PATH" ]; then
    echo "Error: $FILE_PATH not found."
    exit 1
fi

echo "Checking if logged into Azure..."
if ! az account show > /dev/null 2>&1; then
    echo "Please run 'az login' first."
    exit 1
fi

echo "Uploading test data..."
echo "Source: $FILE_PATH"
echo "Target: https://$STORAGE_ACCOUNT.dfs.core.windows.net/$CONTAINER/$DEST_PATH"

# Upload using Azure CLI
az storage blob upload \
    --account-name "$STORAGE_ACCOUNT" \
    --container-name "$CONTAINER" \
    --name "$DEST_PATH" \
    --file "$FILE_PATH" \
    --overwrite \
    --auth-mode login

if [ $? -eq 0 ]; then
    echo "--------------------------------------------------------"
    echo "SUCCESS: Test data uploaded successfully."
    echo "Next Step: Run 'load_data.sql' in Synapse Studio."
    echo "--------------------------------------------------------"
else
    echo "--------------------------------------------------------"
    echo "ERROR: Upload failed."
    echo "Please ensure:"
    echo "1. You have 'Storage Blob Data Contributor' permissions on the storage account."
    echo "2. Your IP is allowed through the storage account firewall (if configured)."
    echo "--------------------------------------------------------"
    exit 1
fi
