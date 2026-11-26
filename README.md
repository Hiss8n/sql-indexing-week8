# MySQL Database Backup Assignment

This assignment demonstrates how to use the MySQL `mysqldump` command-line utility to back up a single database and every database on a MySQL server.

## Prerequisites

Before running the commands:

- Install MySQL Server and MySQL Client tools.
- Ensure `mysqldump` is available in your system PATH.
- Know the password for the MySQL `root` account.
- Open the system terminal in the project folder.

## 1. Back Up the `sales` Database

Run:

```bash
mysqldump -u root -p sales > sales_backup.sql
```

This command prompts for the `root` password, exports the complete `sales` database, and saves the SQL statements in `sales_backup.sql`. A complete dump typically includes table structures and their data. The backup can be used to restore the database after accidental changes, data loss, hardware failure, corruption, or a security incident.

Regular backups provide recovery points and reduce the risk of permanent data loss. Backups should be stored in a secure location separate from the database server.

## 2. Back Up All Databases

Run:

```bash
mysqldump -u root -p --all-databases > all_databases_backup.sql
```

The `-u root` option selects the root account, `-p` securely prompts for the password, and `--all-databases` exports every database on the MySQL server. The result is saved as `all_databases_backup.sql`.

A complete server backup is especially important before migration or maintenance. It protects every database from data loss and makes it easier to recreate the server environment on another host. A full server backup may also include database contents and server-wide SQL objects, depending on privileges and MySQL settings.

## Testing the Commands

Run each command in the terminal and enter the password when prompted. Verify the output files with:

```bash
Get-Item sales_backup.sql, all_databases_backup.sql
```

For a different shell or operating system, use `ls -l` instead of the PowerShell command above.

## Notes

- Do not place database passwords directly in commands or scripts.
- Run `mysqldump` from the system terminal, not from inside the MySQL SQL client.
- Keep backups private because they can contain sensitive information.
