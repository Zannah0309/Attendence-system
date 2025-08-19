<html>
<body>
<%@ page import = "java.sql.*" %>

<%
       String cid=request.getParameter("code");
       String ctitle=request.getParameter("title");
       String pid=request.getParameter("programid");

       String bnamei=request.getParameter("insertB");
       String bnames=request.getParameter("searchB");
       String bnameu=request.getParameter("updateB");
       String bnamed=request.getParameter("deleteB");

            if (cid=="") { cid="x"; }
            if (ctitle=="") { ctitle="x"; }
            if (pid=="") { pid="x"; }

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
                   PreparedStatement ps= conn.prepareStatement("insert into course_126 values(?,?,?)");
                   ps.setString(1,cid);
                   ps.setString(2,ctitle);
                   ps.setString(3,pid);
                   ps.executeQuery();
                   out.println("Data Inserted Successfully");
             } 
                      else if ( bnames.equals("Search") && cid.length()==1 && ctitle.length()==1 )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from course_126");
                               while(rs.next())
                                 {
                                    out.print(rs.getString(1));
                                    out.print(", ");
                                    out.print(rs.getString(2));
                                    out.print(", ");
                                    out.print(rs.getString(3));
                                    out.print("<br>");
                                 }
                          }
                   else if ( bnames.equals("Search") && cid.length()>1 && ctitle.length()==1 )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from course_126 where code='"+cid+"'");
                               while(rs.next())
                                 {
                                    out.print(rs.getString(1));
                                    out.print(", ");
                                    out.print(rs.getString(2));
                                    out.print(", ");
                                    out.print(rs.getString(3));
                                    out.print("<br>");
                                 }
                          }
                  else if ( bnames.equals("Search") && ctitle.length()>1 && cid.length()==1 )
                         {
                            Statement st = conn.createStatement();
                            ResultSet rs = st.executeQuery("select * from course_126 where title='"+ctitle+"'");
                            while(rs.next())
                              {
                                 out.print(rs.getString(1));
                                 out.print(", ");
                                 out.print(rs.getString(2));
                                 out.print(", ");
                                 out.print(rs.getString(3));
                                 out.print("<br>");
                              }
                          }
                  else if ((bnameu.equals("Update")) && (ctitle.length()>1) && (cid.length()>1) )
                          {
                               PreparedStatement ps= conn.prepareStatement("update course_126 set title=? where program_id='" +pid+ "'");
                               ps.setString(1,ctitle);
                               ps.setString(2,pid);
                               ps.executeQuery();
                               out.print("Data Updated based on the Program ID");
                          }
                  else if ( bnamed.equals("Delete") && cid.length()>1)
                         {
                            Statement st = conn.createStatement();
                            ResultSet rs = st.executeQuery("delete from course_126 where program_id='"+pid+"'");
                            out.print("Data Deleted based on the Program ID");
                         }
          }
                catch(Exception e)
             {
               out.println(e);
             }
%>
           </br>
         <a href="course.html">visit again</a>
</body>
</html>