<html>
<body>
<center>
<h1>User Panel</h1>
<%
            String pa=(String)session.getAttribute("access");
            if(pa != "dashbord2")
            {
                 response.sendRedirect("login.html");
            }
           else
            {
                 out.print("Welcome");
            }
%>
<table>
<tr>
        <td><b><a href="attendence.html">Daily Attendence</b></a></td>
</tr>
<tr>
        <td><b><a href="report.html">Attendence Report</b></a></td>
</tr>
<tr>
        <td><b><a href="login.html">Back to Login</b></a></td>
</tr>
</center>
</body>
</html>