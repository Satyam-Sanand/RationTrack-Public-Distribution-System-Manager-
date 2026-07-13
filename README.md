
# 🌾 RationTrack – Public Distribution System Manager

A full-stack Java web application for managing government ration (PDS) distribution, built with **Core Java, JDBC, MySQL, JSP/Servlets, Bootstrap 5**.

---

## 📸 Features

| Module | Capabilities |
|---|---|
| **Beneficiary Registry** | Register, edit, search, deactivate beneficiaries with APL/BPL/AAY categories |
| **Stock Inventory** | Track commodity stock (rice, wheat, sugar, etc.), inward/outward transactions, low-stock alerts |
| **Monthly Distribution** | Record distributions with auto-calculated entitlement, duplicate prevention, stock auto-deduction |
| **Pending Collections** | Track which beneficiaries haven't collected their ration yet |
| **Dashboard** | Real-time stats — beneficiary counts, distributions this month, low stock alerts, monthly summary |
| **Login / Auth** | Session-based login with BCrypt password hashing |

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Language | Java 11 |
| Backend | Java Servlets + JSP (Java EE) |
| Database Access | JDBC (no ORM) |
| Database | MySQL 8.x |
| Frontend | Bootstrap 5, Bootstrap Icons |
| Build | Maven |
| Server | Apache Tomcat 9+ |

---

## 🚀 Getting Started

### Prerequisites
- Java 11+
- Maven 3.6+
- MySQL 8.x
- Apache Tomcat 9+ (or use the embedded Tomcat Maven plugin)

### 1. Clone the repository
```bash
git clone https://github.com/your-username/RationTrack.git
cd RationTrack
```

### 2. Set up the database
```bash
mysql -u root -p < schema.sql
```
This creates the `rationtrack_db` database with all tables, seed data, and a default admin user.

### 3. Configure DB credentials

**Option A – Environment variables (recommended):**
```bash
export DB_URL=jdbc:mysql://localhost:3306/rationtrack_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
export DB_USER=root
export DB_PASS=yourpassword
```

**Option B – Edit directly:**  
Open `src/main/java/com/rationtrack/util/DBConnection.java` and update the constants:
```java
private static final String USER     = "root";
private static final String PASSWORD = "yourpassword";
```

### 4. Build the project
```bash
mvn clean package
```

### 5. Run with embedded Tomcat
```bash
mvn tomcat7:run
```

### 6. Open in browser
```
http://localhost:8080/RationTrack
```

**Default credentials:**  
- Username: `admin`  
- Password: `admin123`

---

## 📁 Project Structure

```
RationTrack/
├── schema.sql                          # Full DB schema + seed data
├── pom.xml                             # Maven build file
└── src/main/
    ├── java/com/rationtrack/
    │   ├── model/                      # POJOs: Beneficiary, Stock, DistributionRecord
    │   ├── dao/                        # JDBC DAOs: BeneficiaryDAO, StockDAO, DistributionDAO, AdminDAO
    │   ├── servlet/                    # Servlets: Login, Dashboard, Beneficiary, Stock, Distribution
    │   └── util/                       # DBConnection utility
    └── webapp/
        ├── index.jsp
        └── WEB-INF/
            ├── web.xml
            └── views/                  # JSP pages with Bootstrap 5 UI
                ├── header.jsp / footer.jsp
                ├── login.jsp
                ├── dashboard.jsp
                ├── beneficiaries.jsp / beneficiary_form.jsp
                ├── stock.jsp
                └── distribution.jsp / distribution_form.jsp
```

---

## 🗃️ Database Schema Overview

```
admin_users          → System login accounts (BCrypt hashed passwords)
beneficiaries        → Ration card holders (APL / BPL / AAY categories)
stock_inventory      → Commodity stock levels with thresholds
stock_transactions   → Full audit log of inward/outward stock movements
distribution_records → Monthly distribution records per beneficiary per commodity
entitlement_rules    → Per-category per-commodity quota (kg/member/month)
```

---

## 🔑 Key Design Decisions

- **OOP-based modular design** – Models, DAOs, Servlets cleanly separated
- **Transactional JDBC** – Stock deduction and distribution recording use explicit transactions with rollback
- **Soft deletes** – Beneficiaries are deactivated, not deleted, preserving historical records
- **Duplicate prevention** – System prevents double-distribution for same beneficiary/commodity/month
- **Entitlement engine** – Auto-calculates eligible quantity based on category × family size
- **BCrypt auth** – Passwords are never stored in plain text

---

## 🤝 Contributing

Pull requests welcome. For major changes, open an issue first.

---

## 📄 License

MIT License
