🍔 Byte-to-Byte – Full-Stack Food Delivery Web Application

Byte-to-Byte is a full food delivery web application built using
Java SE (Core Java + JDBC) and Jakarta EE (JSP, Servlets).
It follows the MVC architecture and implements the DAO design pattern to cleanly separate presentation, business logic, and data access.

The system allows users to register, login, browse restaurants, view menus, add items to cart, place orders, and confirm delivery.
Admins can manage restaurants, menus, and order details.
MySQL is used as the backend database.

🚀 Features
User Features
---------------
Register & Login
Browse restaurants
View menu items
Add items to cart
Place & confirm orders
OTP-based order confirmation
View order summary
Admin Features
-------------
Admin login & registration
Add restaurants
Add menu items
Manage menu & orders
View all customer orders

🧑‍💻 Tech Stack

Layer	       Technology
-------       ----------
Frontend	    JSP, HTML, CSS
Controller  	Java Servlets
Backend     Logic	Core Java (SE), MVC, DAO Pattern
Database    	MySQL + JDBC
Server	     Apache Tomcat
Architecture	 MVC (Model-View-Controller)

📂 Project Structure

Byte2BiteApp/
│
├── src/main/java/
│   ├── com/b2b/controllers/     # Servlets (Controllers)
│   ├── com/b2b/dao/              # DAO Interfaces
│   ├── com/b2b/daoimpl/          # DAO Implementations
│   ├── com/b2b/models/           # POJO Classes
│   └── com/b2b/util/             # DB Connection (MyConnection)
│
├── src/main/webapp/
│   ├── *.jsp                     # JSP Views
│   ├── css/                      # Styles
│   └── images/                   # Assets
│
└── WEB-INF/
    └── web.xml                   # Servlet Configuration

🧱 Architecture Overview

1️⃣ MVC Architecture

Model: POJOs like User, Restaurant, Menu, Order
View: JSP pages displaying data and forms
Controller: Servlets handling requests (e.g. AddMenuServlet, OrderServlet)

2️⃣ DAO Design Pattern

Keeps database logic separate
Interface: AdminDAO, MenuDAO, OrderDAO
Implementation: AdminDAOImpl, etc.
Helps maintain clean, modular, reusable code

3️⃣ JDBC Layer

Connection handled by MyConnection class
Uses PreparedStatement for secure queries
Stores all data in MySQL tables
