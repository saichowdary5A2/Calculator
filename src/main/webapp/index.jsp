<%@ page contentType="text/html; charset=UTF-8" %>
<%
    String result = null;
    String error = null;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            double a = Double.parseDouble(request.getParameter("first"));
            double b = Double.parseDouble(request.getParameter("second"));
            String op = request.getParameter("operation");

            double answer = 0;

            switch (op) {
                case "add":
                    answer = a + b;
                    break;
                case "subtract":
                    answer = a - b;
                    break;
                case "multiply":
                    answer = a * b;
                    break;
                case "divide":
                    if (b == 0) {
                        throw new ArithmeticException("Cannot divide by zero");
                    }
                    answer = a / b;
                    break;
                default:
                    throw new IllegalArgumentException("Invalid operation");
            }

            result = String.valueOf(answer);

        } catch (Exception e) {
            error = e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Java 21 Calculator</title>
</head>
<body>
    <h1>Welcome to Java Calculator</h1>

    <form method="post">
        <input type="number" step="any"
               name="first" placeholder="First number" required>

        <br><br>

        <select name="operation">
            <option value="add">Addition (+)</option>
            <option value="subtract">Subtraction (-)</option>
            <option value="multiply">Multiplication (*)</option>
            <option value="divide">Division (/)</option>
        </select>

        <br><br>

        <input type="number" step="any"
               name="second" placeholder="Second number" required>

        <br><br>

        <button type="submit">Calculate</button>
    </form>

    <% if (result != null) { %>
        <h2>Result: <%= result %></h2>
    <% } %>

    <% if (error != null) { %>
        <h2>Error: <%= error %></h2>
    <% } %>
</body>
</html>