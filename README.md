# Ocean View Resort - Management System

A Java EE web application for managing hotel reservations, rooms, and staff. Built with Servlets, JSP, and MySQL.

---

## 🛠️ Setup Instructions for Grading

This project uses a MySQL database. In order to run the project, please import the provided SQL file to create the `oceanview` database.

### 1. Database Setup
1. Open **MySQL Workbench** or **phpMyAdmin** (XAMPP/WAMP).
2. Execute the `oceanview.sql` script located in the root directory of this repository.
   - *In MySQL Workbench:* Go to **File > Run SQL Script**, select `oceanview.sql`, and run it.
   - *In phpMyAdmin:* Select the Import tab, upload `oceanview.sql`, and click "Go".
3. Check your MySQL credentials. The project is currently configured to connect using:
   - **Username:** `root`
   - **Password:** `root123`
   *(If your MySQL server uses a different username/password, please update `src/main/java/com/oceanview/DBConnection.java` before running).*

### 2. Running the Application
1. Open the project in **Apache NetBeans** (or your Java IDE of choice).
2. Right-click the project folder and select **Clean and Build**.
3. Right-click the project and select **Run** (Deploys to Apache Tomcat/TomEE).

---

## 🔐 Default Login Credentials

The `oceanview.sql` script automatically inserts these default accounts for testing:

| Role | Username | Password | Features / Access Level |
| :--- | :--- | :--- | :--- |
| **Manager / Admin** | `admin` | `admin123` | Can view all system reservations, see financial totals, and **create new staff accounts**. |
| **Staff** | `staff1` | `staffpass` | Can view all active reservations. Cannot create other staff. |
| **Guest** | `johndoe` | `guest123` | Can book new rooms and view their personal past reservations. |

*Visitors can also freely register their own Guest accounts via the 'Register' page. For security reasons, public registrants are forcefully assigned the guest role.*
