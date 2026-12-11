
package com.employee;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/InsertEmployeeServlet")
public class InsertEmployeeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;


    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {


        // Get data from frontend

        int empno = Integer.parseInt(
                request.getParameter("empno")
        );

        String ename =
                request.getParameter("ename");

        String job =
                request.getParameter("job");

        double sal = Double.parseDouble(
                request.getParameter("sal")
        );


        Connection con = null;
        PreparedStatement pstmt = null;


        try {

            // Load Oracle Driver

            Class.forName(
                "oracle.jdbc.driver.OracleDriver"
            );


            // Database details

            String url =
                "jdbc:oracle:thin:@localhost:1521:xe";

            String userid =
                "system";

            String password =
                "anwesha";


            // Connect to Oracle

            con = DriverManager.getConnection(
                url,
                userid,
                password
            );


            // SQL query

            String query =
                "INSERT INTO EMP1 " +
                "(EMPNO, ENAME, JOB, SAL) " +
                "VALUES (?, ?, ?, ?)";


            pstmt = con.prepareStatement(query);


            // Set values

            pstmt.setInt(1, empno);

            pstmt.setString(2, ename);

            pstmt.setString(3, job);

            pstmt.setDouble(4, sal);


            // Execute INSERT

            int result =
                pstmt.executeUpdate();


            if (result > 0) {

                // Successfully inserted

                response.sendRedirect(
                    "insert.jsp?success=true"
                );

            }

        }
        catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                "Error: " + e.getMessage()
            );

        }
        finally {

            try {

                if (pstmt != null)
                    pstmt.close();

                if (con != null)
                    con.close();

            }
            catch (Exception e) {

                e.printStackTrace();

            }

        }

    }

}

