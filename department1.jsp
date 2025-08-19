<html>
<body>
<%@ page import = "java.sql.*" %>

<%
       String did=request.getParameter("deptid");
       String dname=request.getParameter("deptname");

       String bnamei=request.getParameter("insertB");
       String bnames=request.getParameter("searchB");
       String bnameu=request.getParameter("updateB");
       String bnamed=request.getParameter("deleteB");

            if (did=="") { did="x"; }
            if (dname=="") { dname="x"; }

            if (bnamei==null) { bnamei="x"; }
            if (bnames==null) { bnames="x"; }
            if (bnameu==null) { bnameu="x"; }
            if (bnamed==null) { bnamed="x"; }

         try
             {
                  Class.forName("oracle.jdbc.driver.OracleDriver");
                  Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521/xe","system","a123456");
                       if (bnamei.equals("Insert"))
             {
                   PreparedStatement ps= conn.prepareStatement("insert into department_126 values(?,?)");
                   ps.setString(1,did);
                   ps.setString(2,dname);
                   ps.executeQuery();
                   out.println("Data Inserted Successfully");
             }
                   else if ( bnames.equals("Search") && did.length()==1 )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from department_126");
                               while(rs.next())
                                 {
                                    out.print(rs.getString(1));
                                    out.print(", ");
                                    out.print(rs.getString(2));
                                    out.print("<br>");
                                 }
                          }
                  else if ( bnames.equals("Search") && did.length()>1)
                         {
                            Statement st = conn.createStatement();
                            ResultSet rs = st.executeQuery("select * from department_126 where dept_id='"+did+"'");
                            while(rs.next())
                              {
                                 out.print(rs.getString(1));
                                 out.print(", ");
                                 out.print(rs.getString(2));
                                 out.print("<br>");
                              }
                          }
                  else if ((bnameu.equals("Update")) && (did.length()>1) && (dname.length()>1) )
                          {
                               PreparedStatement ps= conn.prepareStatement("update department_126 set dept_name=? where dept_id='" +did+ "'");
                               ps.setString(1,dname);
                               ps.executeQuery();
                               out.print("Data Updated based on the Department ID");
                          }
                  else if ( bnamed.equals("Delete") && did.length()>1)
                         {
                            Statement st = conn.createStatement();
                            ResultSet rs = st.executeQuery("delete from department_126 where dept_id='"+did+"'");
                            out.print("Data Deleted based on the Department ID");
                         }
          }
                catch(Exception e)
             {
               out.println(e);
             }
%>
           </br>
         <a href="department1.html">visit again</a>
</body>
</html>