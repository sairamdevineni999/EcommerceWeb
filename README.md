# 🛒 EcommerceWeb

A Java web e-commerce store built with **Servlets, JSP and MySQL** (MVC pattern). Customers can browse products, manage a cart and place orders. The shop admin manages categories, products and orders.

---

## 📑 Table of Contents
- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Prerequisites](#-prerequisites)
- [Database Setup](#-database-setup)
- [Run the Project](#-run-the-project)
- [URL Routes](#-url-routes)

---

## ✨ Features

### 👤 Customers
- Register, log in and log out
- View and edit profile
- Browse products by category
- Add to cart, update quantity, remove items
- Place orders and view order history & order details

### 🛠 Admin (Shop Owner)
- Admin login
- Dashboard
- Add categories
- Add, edit and delete products (with images)
- View all orders and their details

---

## 🧰 Tech Stack

| Layer | Technology |
|------|------------|
| Language | Java 21 |
| Web | Jakarta Servlets 5.0, JSP |
| Server | Apache Tomcat 10.1 |
| Database | MySQL (JDBC, `mysql-connector-j`) |
| Frontend | JSP + CSS |
| IDE | Eclipse (Dynamic Web Project) |

---

## 📂 Project Structure

```
EcommerceWeb/
├── src/main/java/com/ecommerce/
│   ├── controller/        # Servlets: Auth, User, Admin, Product, Category, Cart, Order
│   ├── dao/               # Database access (DBConnection + one DAO per table)
│   └── model/             # User, Product, Category, CartItem, Order, OrderItem
├── src/main/webapp/
│   ├── index.jsp          # Landing page
│   ├── admin-login.jsp    # Admin login
│   ├── css/style.css
│   └── WEB-INF/
│       ├── web.xml
│       ├── admin/         # dashboard, addProduct, edit_product, ManageProducts, addCategory, viewOrders, order_details
│       ├── user/          # home, login, register, profile, edit_profile, cart, orders, order_details
│       └── shared/        # navbar
├── schema.sql         # Database tables + sample data
├── pom.xml            # Maven build (creates EcommerceWeb.war)
├── .classpath / .project / .settings/   # Eclipse project files
└── README.md
```

---

## ✅ Prerequisites
- **JDK 21**
- **Apache Tomcat 10.1**
- **MySQL 8+**
- **Maven** (or Eclipse IDE for Enterprise Java)

---

## 🗄 Database Setup

1. Create all tables plus sample data (admin login `admin` / `admin123`):
   ```bash
   mysql -u root -p < schema.sql
   ```
2. Make sure your MySQL login matches `src/main/java/com/ecommerce/dao/DBConnection.java` (default `root` / `root`):
   ```java
   URL      = "jdbc:mysql://localhost:3306/ecommerce_db";
   USERNAME = "root";
   PASSWORD = "root";
   ```

---

## 🚀 Run the Project

**Option A: Maven + Tomcat (command line, e.g. macOS)**
```bash
brew install mysql maven tomcat@10        # one time
brew services start mysql
mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED BY 'root';"   # one time
mysql -u root -proot < schema.sql                                          # one time

mvn package
cp target/EcommerceWeb.war "$(brew --prefix tomcat@10)/libexec/webapps/"
"$(brew --prefix tomcat@10)/bin/catalina" run
```
Then open **http://localhost:8080/EcommerceWeb/**. Stop the server with `Ctrl+C`.

**Option B: Eclipse**
1. `File → Import → Existing Projects into Workspace` and select this folder.
2. Add Tomcat 10.1 under `Window → Preferences → Server → Runtime Environments`.
3. Put the MySQL Connector/J jar in `src/main/webapp/WEB-INF/lib/`.
4. Right-click the project → `Run As → Run on Server`.

**Admin panel:** http://localhost:8080/EcommerceWeb/admin-login.jsp (`admin` / `admin123`)

---

## 🔗 URL Routes

| Servlet | Path | Purpose |
|---------|------|---------|
| `AuthServlet` | `/auth/*` | Register, login, logout |
| `UserServlet` | `/user/*` | Home, profile |
| `ProductServlet` | `/product/*` | Product listing & management |
| `CategoryServlet` | `/category/*` | Categories |
| `CartServlet` | `/cart/*` | Cart operations |
| `OrderServlet` | `/order/*` | Checkout & orders |
| `AdminServlet` | `/admin/*` | Admin dashboard & actions |

---

## ⚠️ Notes
- Passwords are stored in plain text. Hash them (for example with BCrypt) before using this anywhere real.
- Don't commit your real database password.
