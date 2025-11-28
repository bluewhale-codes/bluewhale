<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Feedback Submitted</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f3f6ff;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 60%;
            margin: 80px auto;
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.15);
            text-align: center;
        }

        h1 {
            color: #2e7d32;
            font-size: 30px;
        }

        .msg {
            margin-top: 15px;
            font-size: 18px;
            color: #333;
        }

        .btn {
            margin-top: 25px;
            padding: 10px 20px;
            background: #3949ab;
            color: white;
            text-decoration: none;
            font-size: 17px;
            border-radius: 5px;
            display: inline-block;
        }

        .btn:hover {
            background: #303f9f;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Thank You! 🎉</h1>

    <p class="msg">Your feedback has been successfully recorded.</p>

    <a href="feedback.jsp" class="btn">Submit Another Feedback</a>
</div>

</body>
</html>
