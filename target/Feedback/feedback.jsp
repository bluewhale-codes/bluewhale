<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.Map" %>
<%
    Map<String,String> errors = (Map<String,String>) request.getAttribute("errors");

    String batch = (String) request.getAttribute("batch");
    String studentName = (String) request.getAttribute("studentName");
    String roll = (String) request.getAttribute("rollNumber");
    String course = (String) request.getAttribute("courseCode");
    String rating = (String) request.getAttribute("rating");
    String comments = (String) request.getAttribute("comments");

    if (rating == null) rating = "1";
%>

<!DOCTYPE html>
<html>
<head>
    <title>Batch Wise Feedback Form</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
            background: #f2f2f2;
        }
        .container {
            background: white;
            padding: 20px;
            border-radius: 8px;
            width: 450px;
            margin: auto;
            box-shadow: 0 0 10px #ccc;
        }
        input, select, textarea {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            margin-bottom: 10px;
            border-radius: 5px;
            border: 1px solid #888;
        }
        .error {
            color: red;
            font-size: 14px;
        }
        .invalid {
            border-color: red !important;
            background: #ffe5e5;
        }
    </style>

    <!-- BATCH → COURSE DYNAMIC LOGIC -->
    <script>
        function updateCourses() {
            const batch = document.getElementById("batch").value;
            const courseSelect = document.getElementById("courseCode");

            courseSelect.innerHTML = ""; // clear previous options

            if (batch === "A") {
                courseSelect.innerHTML =
                        "<option value=''>--Select--</option>" +
                        "<option value='MCA101'>MCA101</option>" +
                        "<option value='MCA102'>MCA102</option>" +
                        "<option value='MCA103'>MCA103</option>";
            } else if (batch === "B") {
                courseSelect.innerHTML =
                        "<option value=''>--Select--</option>" +
                        "<option value='MCA201'>MCA201</option>" +
                        "<option value='MCA202'>MCA202</option>" +
                        "<option value='MCA203'>MCA203</option>";
            }
        }
    </script>
</head>

<body onload="updateCourses()">

<div class="container">
    <h2>Batch-wise Feedback Form</h2>

    <form action="SubmitFeedbackServlet" method="post">

        <!-- Batch -->
        <label>Batch:</label>
        <select name="batch" id="batch" onchange="updateCourses()"
                class="<%= errors != null && errors.get("batchError") != null ? "invalid" : "" %>">
            <option value="">--Select Batch--</option>
            <option value="A" <%= "A".equals(batch) ? "selected" : "" %>>Batch A</option>
            <option value="B" <%= "B".equals(batch) ? "selected" : "" %>>Batch B</option>
        </select>
        <div class="error"><%= errors != null ? errors.get("batchError") : "" %></div>

        <!-- Student Name -->
        <label>Student Name:</label>
        <input type="text" name="studentName" value="<%= studentName != null ? studentName : "" %>"
               class="<%= errors != null && errors.get("nameError") != null ? "invalid" : "" %>">
        <div class="error"><%= errors != null ? errors.get("nameError") : "" %></div>

        <!-- Roll Number -->
        <label>Roll Number:</label>
        <input type="text" name="rollNumber" value="<%= roll != null ? roll : "" %>"
               class="<%= errors != null && errors.get("rollError") != null ? "invalid" : "" %>">
        <div class="error"><%= errors != null ? errors.get("rollError") : "" %></div>

        <!-- Course Code -->
        <label>Course Code:</label>
        <select id="courseCode" name="courseCode"
                class="<%= errors != null && errors.get("courseError") != null ? "invalid" : "" %>">
        </select>
        <div class="error"><%= errors != null ? errors.get("courseError") : "" %></div>

        <!-- Rating -->
        <label>Feedback Rating (1–5):</label>
        <select name="rating">
            <option value="1" <%= rating.equals("1") ? "selected" : "" %>>1</option>
            <option value="2" <%= rating.equals("2") ? "selected" : "" %>>2</option>
            <option value="3" <%= rating.equals("3") ? "selected" : "" %>>3</option>
            <option value="4" <%= rating.equals("4") ? "selected" : "" %>>4</option>
            <option value="5" <%= rating.equals("5") ? "selected" : "" %>>5</option>
        </select>
        <div class="error"><%= errors != null ? errors.get("ratingError") : "" %></div>

        <!-- Comments -->
        <label>Additional Comments:</label>
        <textarea name="comments" rows="4"
                  class="<%= errors != null && errors.get("commentsError") != null ? "invalid" : "" %>"
        ><%= comments != null ? comments : "" %></textarea>
        <div class="error"><%= errors != null ? errors.get("commentsError") : "" %></div>

        <!-- Submit Confirmation -->
        <label>
            <input type="checkbox" required>
            Are you sure you want to submit feedback?
        </label>

        <br><br>

        <button type="submit" style="padding:10px; width:100%; background:#4CAF50; color:white; border:none; border-radius:5px;">
            Submit Feedback
        </button>

    </form>
</div>

</body>
</html>
