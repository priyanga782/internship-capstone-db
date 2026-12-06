# PostgreSQL Performance & Transactions Capstone

Capstone database project built on **PostgreSQL 17** (`internship_db` on port `5434`), covering transaction scripts, performance optimization, database programmability, schema migrations, and backup verification.

## Repository Structure

* `capstone_db/backups/internship_db_backup.sql` — Full database backup (~2.19 MB), verified via test restore (`60,011` summary rows and `2` audit log rows)
* `capstone_db/migrations/v1_add_delivery_note_up.sql` — Forward migration to add delivery note support
* `capstone_db/migrations/v1_add_delivery_note_down.sql` — Rollback migration for delivery note changes
* `capstone_db/programmability/place_order_proc.sql` — Stored procedure for placing orders
* `capstone_db/programmability/audit_trigger.sql` — Audit log table and trigger (`trg_order_audit`)
* `capstone_db/views/order_summary_view.sql` — Summary view for order reporting
* `transaction_scripts.sql` — Transaction execution and testing scripts
* `optimization_report.md` — Query and transaction optimization notes

## Backup & Restore Verification

Restore the backup into a temporary test database to verify integrity:

```powershell
& "C:\Program Files\PostgreSQL\17\bin\createdb.exe" -U postgres -p 5434 test_restore_db
& "C:\Program Files\PostgreSQL\17\bin\psql.exe" -U postgres -p 5434 -d test_restore_db -f "capstone_db/backups/internship_db_backup.sql"
& "C:\Program Files\PostgreSQL\17\bin\psql.exe" -U postgres -p 5434 -d test_restore_db -c "SELECT COUNT(*) AS summary_count FROM order_summary_view; SELECT COUNT(*) AS audit_count FROM order_audit_log;"
```

Drop the test database after verification:

```powershell
& "C:\Program Files\PostgreSQL\17\bin\dropdb.exe" -U postgres -p 5434 test_restore_db
```
