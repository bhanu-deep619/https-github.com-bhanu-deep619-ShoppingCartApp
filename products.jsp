<%@ page import="java.util.*,com.example.shopping.model.Product" %>
<html>
<head><title>Product List</title></head>
<body>
<h2>Available Products</h2>
<table border="1" cellpadding="8">
<tr><th>ID</th><th>Name</th><th>Price</th><th>Action</th></tr>

<%
List<Product> products = (List<Product>)request.getAttribute("products");
if (products != null) {
  for (Product p : products) {
%>
<tr>
  <td><%= p.getId() %></td>
  <td><%= p.getName() %></td>
  <td>₹<%= p.getPrice() %></td>
  <td>
    <form action="AddToCartServlet" method="post">
      <input type="hidden" name="id" value="<%= p.getId() %>">
      <input type="hidden" name="name" value="<%= p.getName() %>">
      <input type="hidden" name="price" value="<%= p.getPrice() %>">
      <input type="submit" value="Add to Cart">
    </form>
  </td>
</tr>
<%
  }
}
%>
</table>

<br><a href="ViewCartServlet">🛒 View Cart</a>
</body>
</html>
