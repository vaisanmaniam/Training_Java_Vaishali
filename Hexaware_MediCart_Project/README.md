# Hexaware MediCart – Java + MySQL

A console-based starter project built against the MediCart case study.

## Requirements
- JDK 21+
- MySQL 8.0+
- Maven 3.9+
- MySQL Workbench
- Eclipse, IntelliJ IDEA or VS Code

## Setup and run
1. In MySQL Workbench, execute `Database/schema.sql`.
2. Execute `Database/seed_data.sql`.
3. Execute `Database/verification_queries.sql`. Confirm six tables and 200 Stock rows.
4. Open `MediCart_Java/src/main/resources/db.properties` and replace `CHANGE_ME` with your local MySQL password.
5. Import `MediCart_Java` as an existing Maven project in Eclipse/IDEA.
6. Run Maven `clean test`.
7. Run `com.medicart.main.MainModule`.
