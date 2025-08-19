<html>
<body>
<%@ page import = "java.sql.*" %>

<%
       String tid=request.getParameter("teacherid");
       String tname=request.getParameter("teachername");
       String did=request.getParameter("deptid");

       String bnamei=request.getParameter("insertB");
       String bnames=request.getParameter("searchB");
       String bnameu=request.getParameter("updateB");
       String bnamed=request.getParameter("deleteB");

            if (tid=="") { tid="x"; }
            if (tname=="") { tname="x"; }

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
                   PreparedStatement ps= conn.prepareStatement("insert into teacher_126 values(?,?,?)");
                   ps.setString(1,tid);
                   ps.setString(2,tname);
                   ps.setString(3,did);
                   ps.executeQuery();
                   out.println("Data Inserted Successfully");
             }
                   else if ( bnames.equals("Search") && tid.length()==1 )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from teacher_126");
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
                  else if ( bnames.equals("Search") && tid.length()>1)
                         {
                            Statement st = conn.createStatement();
                            ResultSet rs = st.executeQuery("select * from teacher_126 where teacher_id='"+tid+"'");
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
                  else if ((bnameu.equals("Update")) && (tid.length()>1) && (tname.length()>1) )
                          {
                               PreparedStatement ps= conn.prepareStatement("update teacher_126 set teacher_name=? where teacher_id='" +tid+ "'");
                               ps.setString(1,tid);
                               ps.setString(2,tname);
                               ps.executeQuery();
                               out.print("Data Updated based on the Program ID");
                          }
                  else if ( bnamed.equals("Delete") && tid.length()>1)
                         {
                            Statement st = conn.createStatement();
                            ResultSet rs = st.executeQuery("delete from teacher_126 where teacher_id='"+tid+"'");
                            out.print("Data Deleted based on the Program ID");
                         }
          }
                catch(Exception e)
             {
               out.println(e);
             }
%>
           </br>
         <a href="teacher.html">Insert again.</a>
</body>
</html>