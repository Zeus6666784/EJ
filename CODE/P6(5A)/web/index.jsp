<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.Date" %>

<html>
    <head>
        <title>JSP Directives and Implicit Objects</title>

        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f2f2f2;
                margin: 0;
                padding: 30px;
            }

            .container {
                width: 80%;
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

            h3 {
                background-color: #333;
                color: white;
                padding: 10px;
                border-radius: 5px;
            }

            p {
                padding: 8px;
                margin: 5px 0;
                background-color: #f8f8f8;
                border-left: 4px solid #333;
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

            <h2>JSP Directives and Implicit Objects</h2>

            <h3>JSP Directives</h3>

            <p>Language: Java</p>
            <p>Content Type: <%= response.getContentType()%></p>
            <p>Current Date: <%= new Date()%></p>

            <h3>Implicit Objects</h3>

            <p>1. Request Method: <%= request.getMethod()%></p>
            <p>2. Response Content Type: <%= response.getContentType()%></p>
            <p>3. Session ID: <%= session.getId()%></p>
            <p>4. Application Server: <%= application.getServerInfo()%></p>
            <p>5. Page Name: <%= page.getClass().getName()%></p>
            <p>6. PageContext: <%= pageContext.getClass().getName()%></p>
            <p>7. Request Parameter: <%= request.getParameter("name")%></p>
            <p>8. Config Servlet Name: <%= config.getServletName()%></p>
            <p>9. Exception Object: Exception object is available only in error pages.</p>

            <footer>
                © 2026 Zeus | Lavkush | Roll No: T048 | All Rights Reserved.
            </footer>

        </div>

    </body>
</html>