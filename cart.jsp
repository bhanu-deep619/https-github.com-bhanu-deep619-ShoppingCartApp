<%@ page import="java.util.*,com.example.shopping.model.CartItem" %>
<html>
<head><title>Shopping Cart</title></head>
<body>
<h2>Your Shopping Cart</h2>

<%
List<CartItem> cart = (List<CartItem>)session.getAttribute("cart");
if (cart == null || cart.isEmpty()) {
%>
<p>No items in cart.</p>
<a href="ProductListServlet">Back to Products</a>
<%
} else {
double total = 0;
%>
<table border="1" cellpadding="8">
<tr><th>ID</th><th>Name</th><th>Price</th><th>Quantity</th><th>Total</th></tr>
<%
for (CartItem item : cart) {
  total += item.getTotalPrice();
%>
<tr>
  <td><%= item.getProduct().getId() %></td>
  <td><%= item.getProduct().getName() %></td>
  <td>₹<%= item.getProduct().getPrice() %></td>
  <td>
    <form action="UpdateCartServlet" method="post">
      <input type="hidden" name="id" value="<%= item.getProduct().getId() %>">
      <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1">
      <input type="submit" value="Update">
    </form>
  </td>
  <td>₹<%= item.getTotalPrice() %></td>
</tr>
<%
}
%>
</table>
<h3>Total: ₹<%= total %></h3>
<form action="CheckoutServlet" method="post">
  <input type="submit" value="Proceed to Checkout">
</form>
<br><a href="ProductListServlet">⬅ Back to Products</a>
<%
}
%>
</body>
</html>
