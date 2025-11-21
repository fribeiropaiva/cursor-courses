# Setting Up a Free Oracle Account for PL/SQL Practice

## Overview

Oracle offers a **Free Tier** that includes access to Oracle Cloud Infrastructure (OCI) with Always Free resources, including an Autonomous Database perfect for learning PL/SQL. This guide will walk you through creating your free account and setting up your database.

## What You Get for Free

Oracle Cloud Free Tier includes:
- **Always Free Autonomous Database** (2 databases)
  - 20 GB storage per database
  - 1 OCPU and 1 GB memory per database
  - Perfect for learning and practice
- **Always Free Compute** (limited)
- **No credit card required** for Always Free resources
- **No expiration** - free tier resources remain free as long as you use them

## Step-by-Step Setup Guide

### Step 1: Create an Oracle Cloud Account

1. **Visit Oracle Cloud Free Tier**
   - Go to: https://www.oracle.com/cloud/free/
   - Click **"Start for Free"** or **"Try Oracle Cloud Free Tier"**

2. **Sign Up**
   - Click **"Sign Up for Free"**
   - Fill in your information:
     - Email address
     - Country/Region
     - Full name
     - Cloud account name (choose a unique name)
   - Click **"Verify my Email"**

3. **Verify Your Email**
   - Check your email inbox
   - Click the verification link sent by Oracle
   - You'll be redirected back to complete registration

4. **Complete Registration**
   - Enter your phone number (for verification)
   - Choose a password
   - Select your country
   - Accept the terms and conditions
   - Click **"Start Free Trial"** or **"Create Account"**

5. **Account Verification**
   - Oracle may send a verification code to your phone
   - Enter the code when prompted
   - Your account will be created (this may take a few minutes)

### Step 2: Sign In to Oracle Cloud Console

1. **Access the Console**
   - Go to: https://cloud.oracle.com/
   - Click **"Sign In"**
   - Enter your Cloud Account Name (the one you created)
   - Click **"Next"**
   - Enter your username (email) and password
   - Click **"Sign In"**

2. **Select Your Region**
   - Choose a region close to you for better performance
   - Common regions: US East, US West, EU (Frankfurt), etc.

### Step 3: Create an Autonomous Database

1. **Navigate to Autonomous Database**
   - In the Oracle Cloud Console, click the **hamburger menu** (☰) in the top left
   - Navigate to: **Oracle Database** → **Autonomous Database**

2. **Create Autonomous Database**
   - Click **"Create Autonomous Database"**
   - Choose **"Always Free"** option (if available)
   - Fill in the form:

   **Basic Information:**
   - **Compartment**: Select your root compartment (or create a new one)
   - **Display Name**: e.g., "PLSQL-Practice-DB"
   - **Database Name**: e.g., "PLSQLDB" (must be unique, uppercase)

   **Configuration:**
   - **Workload Type**: Select **"Transaction Processing"** or **"Data Warehouse"** (either works for learning)
   - **Deployment Type**: **"Shared Infrastructure"**
   - **Always Free**: Make sure this is checked/enabled

   **Database Administrator Credentials:**
   - **Username**: ADMIN (default, recommended)
   - **Password**: Create a strong password (save this securely!)
     - Must be 12-30 characters
     - Must include uppercase, lowercase, numbers, and special characters
   - **Confirm Password**: Re-enter your password

   **Network Access:**
   - **Secure access from everywhere**: Selected (for learning purposes)
   - Or **"Secure access from allowed IPs and VCNs only"** if you prefer more security

   **License Type:**
   - **License Included**: Selected (for Always Free)

3. **Create Database**
   - Click **"Create Autonomous Database"**
   - Wait for provisioning (usually 2-5 minutes)
   - You'll see a "Provisioning" status that changes to "Available" when ready

### Step 4: Download Database Credentials and Wallet

1. **Access Your Database**
   - Once the database status is "Available", click on your database name
   - Click **"DB Connection"** button

2. **Download Wallet**
   - Click **"Download Wallet"**
   - Enter a password for the wallet (save this password!)
   - Click **"Download"**
   - Save the wallet file (zip) to a secure location on your computer
   - Extract the wallet files (you'll need these for SQL Developer)

3. **Note Connection Details**
   - Keep the connection strings visible
   - You'll see different connection types:
     - **TLS** (recommended)
     - **TLS (Mutual TLS)**
   - Copy the connection string for later use

### Step 5: Install SQL Developer (Recommended Tool)

SQL Developer is Oracle's free, graphical tool for database development.

1. **Download SQL Developer**
   - Visit: https://www.oracle.com/database/sqldeveloper/
   - Click **"Download SQL Developer"**
   - Choose your platform (Windows, Mac, Linux)
   - Download the installer

2. **Install SQL Developer**
   - **Windows**: Run the installer executable
   - **Mac**: Extract the .dmg file and drag to Applications
   - **Linux**: Extract the zip file and run `sqldeveloper.sh`

3. **First Launch**
   - SQL Developer will ask for Java path (usually auto-detected)
   - If prompted, browse to your Java installation
   - SQL Developer will launch

### Step 6: Connect to Your Database in SQL Developer

1. **Create New Connection**
   - In SQL Developer, click the **green plus icon** (+) or right-click "Connections" → **"New Connection"**

2. **Enter Connection Details**
   - **Name**: PLSQL Practice (or any name you prefer)
   - **Username**: ADMIN
   - **Password**: The password you set when creating the database
   - **Connection Type**: Cloud Wallet
   - **Configuration File**: Browse to the wallet file you downloaded (usually `tnsnames.ora` or the wallet folder)
   - **Service**: Select the service name from the dropdown (usually ends with `_high`, `_medium`, or `_low`)
     - `_high` = High performance
     - `_medium` = Medium performance (recommended for learning)
     - `_low` = Low performance

3. **Test Connection**
   - Click **"Test"** button
   - Status should show "Success"
   - If successful, click **"Save"** and then **"Connect"**

### Step 7: Create Sample Tables (Optional but Recommended)

To practice with the examples in this course, you may want to create sample tables. Here's a simple employees table:

```sql
-- Create employees table
CREATE TABLE employees (
    employee_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(50),
    last_name VARCHAR2(50),
    email VARCHAR2(100),
    phone_number VARCHAR2(20),
    hire_date DATE,
    job_id VARCHAR2(20),
    salary NUMBER(8,2),
    commission_pct NUMBER(2,2),
    manager_id NUMBER,
    department_id NUMBER
);

-- Insert sample data
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@example.com', '555-0101', SYSDATE, 'IT_PROG', 5000, NULL, NULL, 10);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '555-0102', SYSDATE, 'IT_PROG', 6000, NULL, 1, 10);
INSERT INTO employees VALUES (3, 'Bob', 'Johnson', 'bob.johnson@example.com', '555-0103', SYSDATE, 'SA_REP', 4000, 0.1, NULL, 20);
INSERT INTO employees VALUES (4, 'Alice', 'Williams', 'alice.williams@example.com', '555-0104', SYSDATE, 'SA_REP', 4500, 0.15, 3, 20);
INSERT INTO employees VALUES (5, 'Charlie', 'Brown', 'charlie.brown@example.com', '555-0105', SYSDATE, 'IT_PROG', 5500, NULL, 1, 10);

COMMIT;
```

## Alternative: Using Oracle Live SQL (Browser-Based)

If you prefer not to install software, Oracle Live SQL is a free, browser-based SQL environment:

1. **Visit Oracle Live SQL**
   - Go to: https://livesql.oracle.com/

2. **Sign In**
   - Click **"Sign In"**
   - Use your Oracle account (same as Oracle Cloud account)
   - Or create a free account if you don't have one

3. **Start Coding**
   - No installation needed
   - Works directly in your browser
   - Perfect for quick practice and testing

**Note**: Oracle Live SQL has some limitations compared to a full database, but it's great for learning PL/SQL basics.

## Troubleshooting Common Issues

### Issue: "Account verification pending"
- **Solution**: Check your email and phone for verification codes. Wait a few minutes and try again.

### Issue: "Always Free not available"
- **Solution**: Always Free may not be available in all regions. Try selecting a different region (US East, US West, EU Frankfurt usually have it).

### Issue: "Cannot connect to database"
- **Solution**: 
  - Verify your wallet file is correctly configured
  - Check that you're using the correct service name
  - Ensure your IP is allowed (if you restricted access)
  - Verify username and password are correct

### Issue: "Wallet password incorrect"
- **Solution**: The wallet password is different from your database password. It's the password you set when downloading the wallet.

### Issue: "SQL Developer won't start"
- **Solution**: 
  - Ensure Java is installed (Java 11 or later)
  - Check that you have sufficient system resources
  - Try running as administrator (Windows)

## Security Best Practices

1. **Keep Credentials Secure**
   - Never share your database password
   - Store wallet files securely
   - Use strong, unique passwords

2. **Network Security**
   - For production, restrict IP access
   - For learning, "everywhere" access is acceptable

3. **Regular Backups**
   - Always Free tier includes automatic backups
   - Export important data regularly

## Cost Management

- **Always Free resources are truly free** - no charges
- **Monitor your usage** in the Oracle Cloud Console
- **Avoid upgrading** to paid tiers unless necessary
- **Set up billing alerts** if you plan to use paid services

## Next Steps

Once your database is set up and connected:

1. ✅ Test your connection with a simple query:
   ```sql
   SELECT SYSDATE FROM dual;
   ```

2. ✅ Enable output in SQL Developer:
   - Go to **View** → **DBMS Output**
   - Click the green **plus icon** (+)
   - Select your connection

3. ✅ Start with **Lesson 0** (SQL Fundamentals) if you need SQL review

4. ✅ Begin **Lesson 1** (Introduction to PL/SQL)

## Additional Resources

- **Oracle Cloud Documentation**: https://docs.oracle.com/en-us/iaas/Content/Database/Concepts/adboverview.htm
- **SQL Developer Documentation**: https://www.oracle.com/database/sqldeveloper/
- **Oracle Live SQL**: https://livesql.oracle.com/
- **Oracle Learning Library**: https://apexapps.oracle.com/pls/apex/f?p=44785:141:0

## Support

- **Oracle Cloud Support**: Available through the console
- **Community Forums**: https://community.oracle.com/
- **Documentation**: Comprehensive guides available in Oracle Cloud Console

Happy learning! 🚀

