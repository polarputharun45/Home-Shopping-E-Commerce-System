# 🛒 HOME SHOPPING E-Commerce Shopping System

A full-stack **E-Commerce Web Application** developed using **Spring Boot**, **Spring Security**, **Hibernate (JPA)**, **JSP**, and **MySQL**. The application provides a seamless shopping experience for customers while enabling administrators to efficiently manage products, categories, and customers through a secure dashboard.

---

## 📖 Overview

The **HOME SHOPPING E-Commerce Shopping System** is designed to simplify online grocery shopping. It follows the **MVC architecture** and implements **role-based authentication** using Spring Security.

The application consists of two separate modules:

- 👤 **Customer Module** – Register, Login, Browse Products, Search Products, Shopping Cart
- 👨‍💼 **Admin Module** – Secure Dashboard, Product Management, Category Management, Customer Management

---

# ✨ Features

## 👤 Customer Module

- User Registration
- Secure Login
- Browse Products
- Search Products
- Add Products to Cart
- View Shopping Cart
- Remove Products from Cart
- Session-based Authentication

---

## 👨‍💼 Admin Module

- Secure Admin Login
- Admin Dashboard
- Category Management
- Product Management
- Customer Management
- Add New Products
- Update Products
- Delete Products

---

# 🛠️ Technology Stack

| Category | Technologies |
|-----------|--------------|
| Programming Language | Java |
| Backend | Spring Boot, Spring MVC |
| Security | Spring Security |
| ORM | Hibernate (JPA) |
| Database | MySQL |
| Frontend | HTML5, CSS3, Bootstrap 4, JavaScript |
| View Engine | JSP, JSTL |
| Build Tool | Maven |
| IDE | IntelliJ IDEA / VS Code / STS |

---

# 📸 Application Screenshots

## 🏠 Home Page

The landing page displays all available products.

<p align="center">
<img src="screenshots/home.png" width="900">
</p>

---

## 🔐 User Login

Customers can securely log in to access shopping features.

<p align="center">
<img src="screenshots/user-login.png" width="450">
</p>

---

## 📝 User Registration

New users can create an account before shopping.

<p align="center">
<img src="screenshots/user-register.png" width="450">
</p>

---

## 🛍️ Products Page

Browse products with images, pricing, and categories.

<p align="center">
<img src="screenshots/products-page.png" width="900">
</p>

---

## 🛒 Shopping Cart

View products added to the cart and remove items when required.

<p align="center">
<img src="screenshots/cart.png" width="900">
</p>

---

# 👨‍💼 Admin Module

## 🔐 Admin Login

Secure authentication for administrators.

<p align="center">
<img src="screenshots/admin-login.png" width="450">
</p>

---

## 📊 Admin Dashboard

Central dashboard for managing the entire application.

<p align="center">
<img src="screenshots/admin-dashboard.png" width="900">
</p>

---

## 📂 Category Management

Manage product categories by adding, updating, and deleting records.

<p align="center">
<img src="screenshots/category-management.png" width="900">
</p>

---

## 📦 Product Management

View and manage all products available in the system.

<p align="center">
<img src="screenshots/product-management.png" width="900">
</p>

---

## ➕ Add New Product

Add products by specifying category, price, quantity, weight, image URL, and description.

<p align="center">
<img src="screenshots/add-product.png" width="900">
</p>

---

## 👥 Customer Management

View all registered customers.

<p align="center">
<img src="screenshots/customer-management.png" width="900">
</p>

---

# 🔒 Security

The application uses **Spring Security** to implement authentication and authorization.

### Customer Authentication

- User Registration
- Secure Login
- BCrypt Password Encryption
- Session Management

### Admin Authentication

- Role-Based Access Control
- Secure Admin Login
- Protected Dashboard
- Restricted CRUD Operations

---

# 💾 Database

The application uses **MySQL** as the relational database.

### Main Tables

- Customer
- Product
- Category
- Cart

Hibernate (JPA) is used to map Java entities with the database.

---

# 🚀 Getting Started

## Clone the Repository

```bash
git clone https://github.com/YOUR_GITHUB_USERNAME/E-commerce-project-springBoot.git
```

## Open the Project

Import the project into:

- IntelliJ IDEA
- Spring Tool Suite (STS)
- Visual Studio Code

---

## Configure Database

Create a MySQL database and update your credentials in:

```properties
src/main/resources/application.properties
```

Example:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/ecommerce
spring.datasource.username=root
spring.datasource.password=your_password

spring.jpa.hibernate.ddl-auto=update
```

---

## Run the Application

Using Maven:

```bash
mvn spring-boot:run
```

Or run the main Spring Boot application from your IDE.

---

## Access the Application

### Customer Module

```
http://localhost:8080
```

### Admin Module

```
http://localhost:8080/admin/login
```

---

# 📌 Future Enhancements

- Online Payment Gateway
- Order Management
- Wishlist
- Product Reviews & Ratings
- Order History
- Email Notifications
- Product Image Upload
- Responsive Mobile Design

---

# 🤝 Contributing

Contributions are welcome!

If you'd like to improve this project:

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push the branch
5. Open a Pull Request

---

# 📄 License

This project is intended for educational and learning purposes.

---

# 👨‍💻 Author

**POLARPU THARUN**

**B.Tech – Computer Science and Engineering (Artificial Intelligence & Machine Learning)**

Kalasalingam Academy of Research and Education

---

<div align="center">

⭐ **If you found this project helpful, consider giving it a Star!** ⭐

</div>
