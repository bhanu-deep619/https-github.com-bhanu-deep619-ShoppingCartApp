# Shopping Cart Web Application

A simple Java-based e-commerce shopping cart application built with **JSP, Servlets, JDBC, and MySQL**. It demonstrates a basic online-store flow: displaying products, adding items to a session-based cart, updating quantities, viewing totals, and completing a simulated checkout.

## Features

- Display products retrieved from a MySQL database.
- Add products to a shopping cart.
- Store cart items in the user's HTTP session.
- Increase the quantity when an existing product is added again.
- Update item quantities from the cart page.
- Calculate line totals and the overall cart total.
- Complete a basic checkout flow and clear the cart.

## Technology Stack

| Technology | Purpose |
|---|---|
| Java | Application logic |
| JSP | Product, cart, checkout, and confirmation pages |
| Java Servlets | Handle product, cart, and checkout requests |
| JDBC | Connect the application to MySQL |
| MySQL | Store product information |
| Apache Tomcat | Run the Java web application |
| MySQL Connector/J 9.5.0 | JDBC driver |

## Application Flow

1. The application opens ProductListServlet.
2. ProductListServlet retrieves records from the MySQL products table.
3. The products are displayed on products.jsp.
4. AddToCartServlet adds the selected product to the HTTP session cart. If it is already present, its quantity is increased.
5. ViewCartServlet forwards the request to cart.jsp, which displays the items and total.
6. The user can change quantities through UpdateCartServlet.
7. Proceed to Checkout invokes CheckoutServlet, which clears the session cart and forwards the user to order-success.jsp.

## Project Structure

```text
ShoppingCartApp/
├── index.jsp
├── products.jsp
├── cart.jsp
├── checkout.jsp
├── order-success.jsp
└── WEB-INF/
    ├── web.xml
    ├── lib/
    │   └── mysql-connector-j-9.5.0.jar
    └── classes/
        └── com/example/shopping/
            ├── dao/
            │   └── DBUtil.java
            ├── model/
            │   ├── Product.java
            │   └── CartItem.java
            └── servlet/
                ├── ProductListServlet.java
                ├── AddToCartServlet.java
                ├── ViewCartServlet.java
                ├── UpdateCartServlet.java
                └── CheckoutServlet.java
```

The repository contains Java source files and compiled .class files under WEB-INF/classes.

## Prerequisites

- JDK compatible with your Tomcat installation.
- Apache Tomcat with Servlet 3.1 support (for example, Tomcat 8.5).
- MySQL Server.
- An IDE such as Eclipse, IntelliJ IDEA, or NetBeans (optional).

## Database Setup

Create the database:

```sql
CREATE DATABASE shoppingdb;
USE shoppingdb;
```

Create the products table:

```sql
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);
```

Insert sample products:

```sql
INSERT INTO products (name, price) VALUES
('Laptop', 55000.00),
('Headphones', 2500.00),
('Keyboard', 1200.00);
```

The application expects a table named products with id, name, and price columns.

## Database Configuration

Update the connection details in:

WEB-INF/classes/com/example/shopping/dao/DBUtil.java

The current configuration is:

```java
private static final String URL = "jdbc:mysql://localhost:3306/shoppingdb";
private static final String USER = "root";
private static final String PASS = "";
```

Change the username and password to match your local MySQL setup. Do not commit real database credentials to a public repository.

## Running the Application

1. Create the MySQL database and products table using the SQL above.
2. Configure the database username and password in DBUtil.java.
3. Ensure the MySQL Connector/J JAR is available in WEB-INF/lib.
4. Configure the project as a Java web application in your IDE, or package it as a WAR.
5. Deploy it to a compatible Apache Tomcat server.
6. Start Tomcat and open:

```text
http://localhost:8080/ShoppingCartApp/
```

Replace ShoppingCartApp with the actual deployed context path if it differs.

## Main Components

- **Product** – model class containing a product ID, name, and price.
- **CartItem** – represents a product and its quantity, and calculates the line total.
- **DBUtil** – creates a JDBC connection to MySQL.
- **ProductListServlet** – reads products from MySQL and forwards them to the product page.
- **AddToCartServlet** – adds a product to the session cart or increments its quantity.
- **ViewCartServlet** – opens the cart page.
- **UpdateCartServlet** – updates a cart item's quantity.
- **CheckoutServlet** – clears the session cart and displays the order confirmation page.

## Current Scope and Limitations

This is a basic learning/demo shopping cart. Checkout is currently simulated: it clears the cart and displays a success page. The application does not currently implement user accounts, persistent cart storage, database order records, payment processing, inventory management, shipping, or order history.

For a production-ready application, validate incoming values on the server, do not trust product names and prices submitted by the browser, use prepared statements, and add authentication, CSRF protection, and transactional order processing.

## Future Enhancements

- User registration and login.
- Product search, categories, and product details.
- Persistent carts and order history.
- Order and inventory management.
- Payment gateway integration.
- Responsive UI and stronger server-side validation.

## License

No license is specified in this repository. Add a license file if you intend to define permissions for reuse and distribution.
