-- ============================================================
-- QUESTION 1: CREATE A COMPLETE BACKUP OF THE sales DATABASE
-- ============================================================
-- This command should be run in the system terminal, not in the MySQL client.
-- -u root specifies the MySQL username.
-- -p prompts the user to enter the database password.
-- "sales" is the database being backed up.
-- The output is saved in sales_backup.sql.
--
mysqldump -u root -p sales > sales_backup.sql

-- EXPLANATION:
-- This command creates a complete backup of the sales database. A complete
-- mysqldump backup generally includes the database structure, tables, and
-- stored data. Regular backups are important because they protect against
-- hardware failure, accidental data deletion, database corruption, malware,
-- and other unexpected disasters. They also allow a database administrator
-- to restore the database to a recent state.


-- ============================================================
-- QUESTION 2: BACK UP ALL DATABASES ON THE MySQL SERVER
-- ============================================================
-- This command should be run in the system terminal, not in the MySQL client.
-- -u root specifies the MySQL username.
-- -p prompts the user to enter the database password.
-- --all-databases exports every database on the MySQL server.
-- The output is saved in all_databases_backup.sql.
--
mysqldump -u root -p --all-databases > all_databases_backup.sql

-- EXPLANATION:
-- This command creates a complete backup of every database on the server.
-- Backing up all databases is important before server migration because it
-- prevents databases and their data from being omitted during the move. It
-- provides a recovery copy if migration fails or data is lost. The backup
-- also makes it easier to recreate the databases on the destination server.


-- ============================================================
-- QUESTION 3: CREATE A DATA-ONLY BACKUP OF THE sales DATABASE
-- ============================================================
-- This command should be run in the system terminal, not in the MySQL client.
-- -u root specifies the MySQL username.
-- -p prompts the user to enter the database password.
-- --no-create-info prevents the creation of database structure and tables.
-- "sales" is the database being backed up.
-- The output is saved in sales_data_backup.sql.
--
mysqldump -u root -p --no-create-info sales > sales_data_backup.sql

-- EXPLANATION:
-- This command creates a backup of just the data in the sales database,
-- without the database structure or table creation commands. This type of
-- backup is useful for quickly restoring data into an existing database
-- structure or for transferring data between databases. It is smaller in
-- size compared to a complete backup, as it does not include the schema
-- information. Data-only backups are helpful for developers who need to
-- populate a database with test data or for situations where the database
-- structure is already known and only the data needs to be reloaded.
