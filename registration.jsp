<html>
<body>
<%@ page import = "java.sql.*" %>

<%
       String vuname=request.getParameter("sername");
       String vpassword=request.getParameter("password");
       String vfullname=request.getParameter("fullname");
       String vdeptid=request.getParameter("deptid");
       String vsignup=request.getParameter("signupB");
 try
{
                  Class.forName("oracle.jdbc.driver.OracleDriver");
                  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521/xe","system","a123456");
                       if (vsignup.equals("Sign Up"))
             {
                   PreparedStatement ps= conn.prepareStatement("insert into registration_126 values (?,?,?,?)");
                   ps.setString(1,vuname);
                   ps.setString(2,vpassword);
                   ps.setString(3,vfullname);
                   ps.setString(4,vdeptid);
                   ps.executeQuery();
                   out.println("Registration Completed");
                   out.print("<BR>");
             }
}
         catch(Exception e)
             {
               out.print("Fill-up all fields for Registration");
               out.print("<BR>");
               out.print(e);
             }
%>
<a href="registration.html">Back</a>
</body>
</html>