#!/bin/sh
# Builds the preview page from the Markdown file.
cd "$(dirname "$0")"
pandoc task-2-metered-billing.md -f gfm-yaml_metadata_block -t html5 -s --metadata pagetitle="Metered Billing (Task 2 preview)" -c preview.css -A preview-theme-toggle.html -o task-2-metered-billing-preview.html
