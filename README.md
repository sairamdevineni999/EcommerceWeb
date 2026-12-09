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
- [Authors](#-authors)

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
├── .classpath / .project / .settings/   # Eclipse project files
└── README.md
```

---

## ✅ Prerequisites
- **JDK 21**
- **Apache Tomcat 10.1**
- **MySQL 8+**
- **MySQL Connector/J** jar, placed in `src/main/webapp/WEB-INF/lib/` (or in Tomcat's `lib/` folder)
- Eclipse IDE for Enterprise Java (recommended)

---

## 🗄 Database Setup

1. Create the database:
   ```sql
   CREATE DATABASE ecommerce_db;
   USE ecommerce_db;
   ```
2. Create the tables the DAOs use: `users`, `shop_owner`, `categories`, `products`, `cart`, `orders`, `order_items`. The exact columns are in the SQL queries inside `src/main/java/com/ecommerce/dao/`.
3. Add an admin account:
   ```sql
   INSERT INTO shop_owner (username, password) VALUES ('admin', 'admin123');
   ```
4. Update your MySQL login in `src/main/java/com/ecommerce/dao/DBConnection.java`:
   ```java
   URL      = "jdbc:mysql://localhost:3306/ecommerce_db?useSSL=false&serverTimezone=UTC";
   USERNAME = "root";
   PASSWORD = "your_mysql_password";
   ```

---

## 🚀 Run the Project

**Eclipse**
1. `File → Import → Git → Projects from Git` (or `Existing Projects into Workspace`) and select this folder.
2. Add Tomcat 10.1 under `Window → Preferences → Server → Runtime Environments`.
3. Right-click the project → `Run As → Run on Server`.
4. Open **http://localhost:8080/EcommerceWeb/**

**Admin panel:** http://localhost:8080/EcommerceWeb/admin-login.jsp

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

---

## 👥 Authors
- **Sai Ram Venkat Devineni** ([@sairamdevineni999](https://github.com/sairamdevineni999))
- **Hemanth Reddy** ([@HemanthReddy901](https://github.com/HemanthReddy901))
