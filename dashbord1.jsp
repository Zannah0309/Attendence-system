<html>
<body>
<center>
<%
            String pa=(String)session.getAttribute("access");
            if(pa!="dashbord1")
            {
                 response.sendRedirect("login.html");
            }
           else
            {
                 out.print("Welcome");
            }
%>
<h1>Admin Panel</h1>
<table>
<tr>
        <td colspan="2"><a href="department1.html"><b>Department Information</b></a></td>
</tr>
<tr>
        <td colspan="2"><a href="program.html"><b>Program Information</b></a></td>
</tr>
<tr>
        <td colspan="2"><a href="course.html"><b>Course Information</b></a></td>
</tr>
<tr>
        <td colspan="2"><a href="teacher.html"><b>Teacher Information</b></a></td>
</tr>
<tr>
        <td colspan="2"><a href="student.html"><b>Student Information</b></a></td>
</tr>
<tr>
        <td colspan="2"><a href="login.html"><b>Back to Login</b></a></td>
</tr>
</table>
</center>
</body>
</html>