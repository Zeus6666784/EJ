<html>
    <head>
        <title>Student Admission Form</title>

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

            label {
                font-weight: bold;
            }

            input[type="text"],
            select,
            textarea {
                width: 100%;
                padding: 10px;
                margin-top: 5px;
                border: 1px solid #ccc;
                border-radius: 5px;
                box-sizing: border-box;
            }

            textarea {
                height: 80px;
            }

            input[type="radio"],
            input[type="checkbox"] {
                margin-right: 5px;
            }

            input[type="submit"] {
                width: 100%;
                padding: 12px;
                background-color: #333;
                color: white;
                border: none;
                border-radius: 5px;
                cursor: pointer;
            }

            input[type="submit"]:hover {
                background-color: #555;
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

            <h2>Student Admission Form</h2>

            <form action="process.jsp" method="post">

                <label>Name:</label>
                <input type="text" name="name">
                <br><br>

                <label>Age:</label>
                <input type="text" name="age">
                <br><br>

                <label>Email:</label>
                <input type="text" name="email">
                <br><br>

                <label>Mobile:</label>
                <input type="text" name="mobile">
                <br><br>

                <label>Gender:</label>
                <br>
                <input type="radio" name="gender" value="Male"> Male
                <input type="radio" name="gender" value="Female"> Female
                <br><br>

                <label>Course:</label>
                <select name="course">
                    <option value="">Select Course</option>
                    <option value="BSc IT">BSc IT</option>
                    <option value="BCA">BCA</option>
                    <option value="MSc IT">MSc IT</option>
                    <option value="MCA">MCA</option>
                </select>
                <br><br>

                <label>Hobbies:</label>
                <br>
                <input type="checkbox" name="hobby" value="Reading"> Reading
                <input type="checkbox" name="hobby" value="Sports"> Sports
                <input type="checkbox" name="hobby" value="Music"> Music
                <br><br>

                <label>Address:</label>
                <textarea name="address"></textarea>
                <br><br>

                <input type="submit" value="Submit">

            </form>

            <footer>
                © 2026 Zeus | Lavkush | Roll No: T048 | All Rights Reserved.
            </footer>

        </div>

    </body>
</html>