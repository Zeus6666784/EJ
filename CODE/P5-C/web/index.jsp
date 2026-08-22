<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Core Tag Example</title>
    </head>

    <body>

        <h2>JSTL Core Tag Example</h2>

        <c:forEach var="j" begin="5" end="15">
            Item <c:out value="${j}" />
            <br>
        </c:forEach>

    </body>
</html>