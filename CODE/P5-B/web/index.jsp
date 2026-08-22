<%@page contentType="text/html" pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
        <title>JSP Expression Language</title>
    </head>
    <body>
        <!-- Expression 1: Addition -->
        <div>
            <span>Expression 1: 12 + 2 = </span>
            <span>${12 + 2}</span>
        </div>
        <br>
        <!-- Expression 2: Subtraction -->
        <div>
            <span>Expression 2: 20 - 5 = </span>
            <span>${20 - 5}</span>
        </div>
        <br>
        <!-- Expression 3: Multiplication -->
        <div>
            <span>Expression 3: 10 * 5 = </span>
            <span>${10 * 5}</span>
        </div>
        <br>
        <!-- Expression 4: Division -->
        <div>
            <span>Expression 4: 20 / 4 = </span>
            <span>${20 / 4}</span>
        </div>
        <br>
        <!-- Expression 5: Comparison -->
        <div>
            <span>Expression 5: 10 > 5 = </span>
            <span>${10 > 5}</span>
        </div>
        <br>
        <!-- Expression 6: Equality -->
        <div>
            <span>Expression 6: 10 == 10 = </span>
            <span>${10 == 10}</span>
        </div>
    </body>
</html>