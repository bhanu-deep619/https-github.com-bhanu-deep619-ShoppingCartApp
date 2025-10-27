package com.example.shopping.servlet;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;

public class CheckoutServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        session.removeAttribute("cart");
        RequestDispatcher rd = request.getRequestDispatcher("order-success.jsp");
        rd.forward(request, response);
    }
}
