<html>
<body>
<%@ page import = "java.sql.*" %>

<%
       String pid=request.getParameter("programid");
       String pname=request.getParameter("programname");
       String did=request.getParameter("deptid");

       String bnamei=request.getParameter("insertB");
       String bnames=request.getParameter("searchB");
       String bnameu=request.getParameter("updateB");
       String bnamed=request.getParameter("deleteB");

            if (pid=="") { pid="x"; }
            if (pname=="") { pname="x"; }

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
                   PreparedStatement ps= conn.prepareStatement("insert into program_126 values(?,?,?)");
                   ps.setString(1,pid);
                   ps.setString(2,pname);
                   ps.setString(3,did);
                   ps.executeQuery();
                   out.println("Data Inserted Successfully");
             }
                   else if ( bnames.equals("Search") && pid.length()==1 )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from program_126");
                               while(rs.next())
                                 {
                                 out.print(rs.getString(1));
                                 out.print(",          ");
                                 out.print(rs.getString(2));
                                 out.print(",          ");
                                 out.print(rs.getString(3));
                                 out.print("<br>");
                                 }
                          }
                  else if ( bnames.equals("Search") && pid.length()>1)
                         {
                            Statement st = conn.createStatement();
                            ResultSet rs = st.executeQuery("select * from program_126 where program_id='"+pid+"'");
                            while(rs.next())
                              {
                                 out.print(rs.getString(1));
                                 out.print(",          ");
                                 out.print(rs.getString(2));
                                 out.print(",          ");
                                 out.print(rs.getString(3));
                                 out.print("<br>");
                              }
                          }
                  else if ((bnameu.equals("Update")) && (pid.length()>1) && (pname.length()>1) )
                          {
                               PreparedStatement ps= conn.prepareStatement("update program_126 set program_name=? where program_id='" +pid+ "'");
                               ps.setString(1,pid);
                               ps.setString(2,pname);
                               ps.executeQuery();
                               out.print("Data Updated based on the Program ID");
                          }
                  else if ( bnamed.equals("Delete") && pid.length()>1)
                         {
                            Statement st = conn.createStatement();
                            ResultSet rs = st.executeQuery("delete from program_126 where program_id='"+pid+"'");
                            out.print("Data Deleted based on the Program ID");
                         }
          }
                catch(Exception e)
             {
               out.println(e);
             }
%>
           </br>
         <a href="program.html">Insert again.</a>
</body>
</html>