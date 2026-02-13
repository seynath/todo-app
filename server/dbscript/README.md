# Database Scripts

This folder contains SQL scripts for setting up the MySQL database for the Ishadya Task Tracker application.

## Files

- **schema.sql** - Creates the database tables (`users` and `tasks`)
- **data.sql** - Inserts sample/seed data for testing

## Setup Instructions

### Option 1: Manual Execution (Recommended for Development)

1. **Connect to your MySQL database:**
   ```bash
   mysql -h ishadya-tseynath-2648.a.aivencloud.com -P 16559 -u avnadmin -p --ssl-mode=REQUIRED defaultdb
   ```

2. **Run the schema script:**
   ```sql
   source /path/to/server/dbscript/schema.sql;
   ```

3. **Run the data script (optional - for sample data):**
   ```sql
   source /path/to/server/dbscript/data.sql;
   ```

### Option 2: Automatic via Spring Boot

The application is configured with `spring.jpa.hibernate.ddl-auto=update` in `application.properties`, which means:
- Tables will be **automatically created** when you first run the application
- Schema changes will be **automatically applied** on subsequent runs

**Note:** For production, it's recommended to:
1. Set `ddl-auto=validate` or `ddl-auto=none`
2. Use database migration tools like Flyway or Liquibase
3. Manually run the SQL scripts

## Default User Credentials

After running `data.sql`, you can login with:
- **Username:** `demo`
- **Password:** `password123`

## Important Notes

- The BCrypt password hash in `data.sql` is a placeholder. For production, generate a proper hash.
- The sample tasks in `data.sql` are for demonstration purposes only.
- Make sure your MySQL user has CREATE, INSERT, and SELECT privileges.
