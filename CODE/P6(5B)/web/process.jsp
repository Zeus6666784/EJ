<html>
    <head>
        <title>Admission Details</title>

        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f2f2f2;
                margin: 0;
                padding: 30px;
            }

            .container {
                width: 60%;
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
                text-align: center;
                color: #333;
            }

            .details {
                background-color: #f8f8f8;
                padding: 15px;
                border-radius: 5px;
            }

            .error {
                background-color: #ffe6e6;
                color: #cc0000;
                padding: 10px;
                margin: 8px 0;
                border-radius: 5px;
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

            <h2>Admission Details</h2>

            <%
                String name = request.getParameter("name");
                String age = request.getParameter("age");
                String email = request.getParameter("email");
                String mobile = request.getParameter("mobile");
                String gender = request.getParameter("gender");
                String course = request.getParameter("course");
                String address = request.getParameter("address");
                String[] hobbies = request.getParameterValues("hobby");

                boolean valid = true;

                if (name == null || name.trim().equals("")) {
                    out.println("<div class='error'>Name is required.</div>");
                    valid = false;
                }

                if (age == null || age.trim().equals("")) {
                    out.println("<div class='error'>Age is required.</div>");
                    valid = false;
                }

                if (email == null || email.trim().equals("")) {
                    out.println("<div class='error'>Email is required.</div>");
                    valid = false;
                }

                if (mobile == null || mobile.trim().equals("")) {
                    out.println("<div class='error'>Mobile number is required.</div>");
                    valid = false;
                }

                if (gender == null) {
                    out.println("<div class='error'>Please select gender.</div>");
                    valid = false;
                }

                if (course == null || course.equals("")) {
                    out.println("<div class='error'>Please select a course.</div>");
                    valid = false;
                }

                if (hobbies == null) {
                    out.println("<div class='error'>Please select at least one hobby.</div>");
                    valid = false;
                }

                if (address == null || address.trim().equals("")) {
                    out.println("<div class='error'>Address is required.</div>");
                    valid = false;
                }

                if (valid) {
            %>

            <h3>Student Admission Successful</h3>

            <div class="details">

                Name: <%= name%><br><br>

                Age: <%= age%><br><br>

                Email: <%= email%><br><br>

                Mobile: <%= mobile%><br><br>

                Gender: <%= gender%><br><br>

                Course: <%= course%><br><br>

                Hobbies:
                <%
                    for (String hobby : hobbies) {
                        out.println(hobby + " ");
                    }
                %>

                <br><br>

                Address: <%= address%><br><br>

            </div>

            <%
                }
            %>

            <footer>
                © 2026 Zeus | Lavkush | Roll No: T048 | All Rights Reserved.
            </footer>

        </div>

    </body>
</html>