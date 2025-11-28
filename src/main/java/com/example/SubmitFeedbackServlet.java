package com.example;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.*;

@WebServlet("/SubmitFeedbackServlet")
public class SubmitFeedbackServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String batch = request.getParameter("batch");
        String studentName = request.getParameter("studentName");
        String roll = request.getParameter("rollNumber");
        String course = request.getParameter("courseCode");
        String ratingStr = request.getParameter("rating");
        String comments = request.getParameter("comments");

        Map<String, String> errors = new HashMap<>();

        // ===========================
        // VALIDATION SECTION
        // ===========================

        // 1. Batch Validation
        if (batch == null || !(batch.equals("A") || batch.equals("B"))) {
            errors.put("batchError", "Please select a valid batch (A or B).");
        }

        // 2. Student Name Validation
        if (studentName == null || !studentName.matches("[A-Za-z ]+")) {
            errors.put("nameError", "Name must contain only alphabets and spaces.");
        }

        // 3. Roll Number Validation
        if (roll == null || !roll.matches("^[A-Za-z0-9]{8}$")) {
            errors.put("rollError", "Roll number must be exactly 8 alphanumeric characters.");
        }

        // 4. Course Code Validation (dependent on batch)
        if (batch != null) {
            if (batch.equals("A")) {
                List<String> validA = Arrays.asList("MCA101", "MCA102", "MCA103");
                if (!validA.contains(course)) {
                    errors.put("courseError", "Select a valid course for Batch A.");
                }
            } else if (batch.equals("B")) {
                List<String> validB = Arrays.asList("MCA201", "MCA202", "MCA203");
                if (!validB.contains(course)) {
                    errors.put("courseError", "Select a valid course for Batch B.");
                }
            }
        }

        // 5. Rating Validation
        int rating = 0;
        try {
            rating = Integer.parseInt(ratingStr);
            if (rating < 1 || rating > 5) {
                errors.put("ratingError", "Rating must be between 1 and 5.");
            }
        } catch (Exception e) {
            errors.put("ratingError", "Invalid rating value.");
        }

        // 6. Comments Validation (max 200 chars)
        if (comments != null && comments.length() > 200) {
            errors.put("commentsError", "Comments cannot exceed 200 characters.");
        }

        // ===========================
        // IF VALIDATION FAILS → RETURN TO JSP WITH ERRORS
        // ===========================

        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);

            // preserve user inputs
            request.setAttribute("batch", batch);
            request.setAttribute("studentName", studentName);
            request.setAttribute("rollNumber", roll);
            request.setAttribute("courseCode", course);
            request.setAttribute("rating", ratingStr);
            request.setAttribute("comments", comments);

            RequestDispatcher rd = request.getRequestDispatcher("feedback.jsp");
            rd.forward(request, response);
            return;
        }

        // ===========================
        // DATA IS VALID → SAVE TO DATABASE
        // ===========================

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "INSERT INTO feedback (batch, studentName, rollNumber, courseCode, feedbackRating, comments) " +
                    "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, batch);
            ps.setString(2, studentName);
            ps.setString(3, roll);
            ps.setString(4, course);
            ps.setInt(5, rating);
            ps.setString(6, comments);

            ps.executeUpdate();

            // send to success page
            response.sendRedirect("feedback_success.jsp");

        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Error saving feedback: " + e.getMessage() + "</h3>");
        }
    }
}
