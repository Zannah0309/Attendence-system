<html>
<head>
    <title>Attendance Report</title>
</head>
<body>
	<%@ page import="java.sql.*" %>
<center>
    <h2>Attendance Report for Student ID: <%= request.getParameter("student_id") %></h2>
    
    <table border="1">
        <tr align="center">
            <th>Course Code</th>
            <th>Course Title</th>
            <th>Teacher Name</th>
            <th>Date of Attendance</th>
            <th>Semester</th>
            <th>Present</th>
        </tr>

        <%
            String studentId = request.getParameter("student_id");

            if (studentId != null && !studentId.isEmpty()) {
                try {
                    Class.forName("oracle.jdbc.driver.OracleDriver");
                  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521/xe","system","a123456");

                    String data = "SELECT ATTENDENCE_126.CODE, Course126.TITLE, ATTENDENCE_126.TEACHER_ID, " +
                                   "ATTENDENCE_126.DATE_OF_ATTENDENCE, ATTENDENCE_126.SEMESTER, ATTENDENCE_126.PRESENT " +
                                   "FROM ATTENDENCE_126 " +
                                   "JOIN Course_126 ON ATTENDENCE_126.CODE = Course_126.CODE " +
                                   "WHERE ATTENDENCE_126.STUDENT_ID = ?";

                    PreparedStatement ps = conn.prepareStatement(data);
                    ps.setInt(1, Integer.parseInt(studentId));  
                    
                    ResultSet rs = ps.executeQuery();

                    while (rs.next()) {
                        String courseCode = rs.getString("CODE");
                        String courseTitle = rs.getString("TITLE");
                        String teacherId = rs.getString("TEACHER_ID");
                        Date attendanceDate = rs.getDate("DATE_OF_ATTENDANCE");
                        String semester = rs.getString("SEMESTER");
                        int present = rs.getInt("PRESENT");
                        
                        String teacherString = "SELECT NAME FROM TEACHER_126 WHERE TEACHER_ID = ?";
                        PreparedStatement pss = conn.prepareStatement(teacherString);
                        pss.setString(1, teacherId);
                        ResultSet rss = prepareStatement.executeQuery();
                        String teacherName = "";
                        if (rss.next()) {
                            teacherName = rss.getString("NAME");
                        }
                        
        %>
                        <tr align="center">
                            <td><%= courseCode %></td><br><br>
                            <td><%= courseTitle %></td><br><br>
                            <td><%= teacherName %></td><br><br>
                            <td><%= attendanceDate %></td><br><br>
                            <td><%= semester %></td><br><br>
                            <td><%= (present == 1 ? "Present" : "Absent") %></td><br><br>
                        </tr>
        <%
                    }

                } 
				catch (Exception e) 
				{
                    out.println(e);
                }
            } 
			else 
			{
                out.println("Please provide a valid Student ID.");
            }
        %>
    </table>
</center>
</body>
</html>
