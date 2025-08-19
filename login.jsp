<html>
<body>
<center>
<%@ page import="java.sql.*" %>

<%
    String blogin = request.getParameter("loginB");
    String vusername = request.getParameter("sername");
    String vpassword = request.getParameter("password");
    String vs = "";
    session.setAttribute("access", vs);

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "a123456");

        if (blogin.equals("Login") && vusername.length()>1) {
            Statement st = conn.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM registration_126 WHERE sername='" + vusername + "' AND password='" + vpassword + "'");
            
            while (rs.next()) {
               String check=rs.getString(1);
                if (check.equals("admin")) 
                {
                    vs = "dashbord1";
                    session.setAttribute("access", vs);
                    response.sendRedirect("dashbord1.jsp");
                } else {
                    vs = "dashbord2";
                    session.setAttribute("access", vs);
                    response.sendRedirect("dashbord2.jsp");
                }
            } 
        }
    } catch (Exception e) {
        out.print(e);
    }
%>
</center>
</body>
</html>