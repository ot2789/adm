**Expect:**
- **Graph:** `test_truck` is red, `deploy_truck` is grey (skipped), and the run is red.
- **The test log:** a row `| Truck | Cargo Bay in truck.txt | fail |`.
- **`quality_report` still ran** because of `if: always()`. Its card shows `Truck | success | failure | skipped`, and **Test details** has the same `fail` row, with all other rows `pass`.
- **Artifact:** `test-results-truck` was still uploaded, because that upload also has `if: always()`.
- **What to point out:** the report is useful exactly when something broke. Grey means the deploy never ran, so treat it like red.
