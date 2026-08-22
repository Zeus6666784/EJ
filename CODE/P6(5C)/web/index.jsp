<%@ page import="java.sql.*" %>

<html>
    <head>
        <title>E-Commerce Product Details</title>

        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f2f2f2;
                margin: 0;
                padding: 30px;
            }

            .container {
                width: 95%;
                margin: auto;
                background-color: white;
                padding: 25px;
                border-radius: 10px;
                box-shadow: 0 0 10px #aaa;
            }

            h2 {
                text-align: center;
                color: #333;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }

            th {
                background-color: #333;
                color: white;
                padding: 12px;
            }

            td {
                border: 1px solid #ccc;
                padding: 10px;
                text-align: center;
            }

            tr:nth-child(even) {
                background-color: #f2f2f2;
            }

            tr:hover {
                background-color: #e6e6e6;
            }

            footer {
                text-align: center;
                margin-top: 25px;
                padding-top: 15px;
                border-top: 1px solid #ddd;
                color: #666;
                font-size: 14px;
            }
        </style>
    </head>

    <body>

        <div class="container">

            <h2>E-Commerce Product Details</h2>

            <table>

                <tr>
                    <th>Product ID</th>
                    <th>Product Name</th>
                    <th>Category</th>
                    <th>Brand</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Rating</th>
                    <th>Discount</th>
                    <th>Description</th>
                </tr>

                <%
                    Connection con = null;
                    PreparedStatement ps = null;
                    ResultSet rs = null;

                    try {

                        Class.forName("com.mysql.jdbc.Driver");

                        con = DriverManager.getConnection(
                                "jdbc:mysql://localhost:3306/ecommerce",
                                "root",
                                "zeus"
                        );

                        ps = con.prepareStatement("SELECT * FROM product");

                        rs = ps.executeQuery();

                        while (rs.next()) {
                %>

                <tr>
                    <td><%= rs.getInt("product_id")%></td>
                    <td><%= rs.getString("product_name")%></td>
                    <td><%= rs.getString("category")%></td>
                    <td><%= rs.getString("brand")%></td>
                    <td>?<%= rs.getDouble("price")%></td>
                    <td><%= rs.getInt("quantity")%></td>
                    <td><%= rs.getDouble("rating")%></td>
                    <td><%= rs.getDouble("discount")%>%</td>
                    <td><%= rs.getString("description")%></td>
                </tr>

                <%
                        }

                    } catch (Exception e) {

                        out.println("<p>Error: " + e.getMessage() + "</p>");

                    } finally {

                        try {
                            if (rs != null) {
                                rs.close();
                            }
                            if (ps != null) {
                                ps.close();
                            }
                            if (con != null) {
                                con.close();
                            }
                        } catch (SQLException e) {
                            out.println("<p>Error closing database connection.</p>");
                        }
                    }
                %>

            </table>

            <footer>
                © 2026 Zeus | Lavkush | Roll No: T048 | All Rights Reserved.
            </footer>

        </div>

    </body>
</html>