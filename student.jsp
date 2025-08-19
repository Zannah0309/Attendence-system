<html>
<body>
<%@ page import = "java.sql.*" %>

<%
       String sid=request.getParameter("studentid");
       String sname=request.getParameter("name");
       String pid=request.getParameter("programid");
       String dob=request.getParameter("dateofbirth");
       String cno=request.getParameter("cellno");


       String bnamei=request.getParameter("insertB");
       String bnames=request.getParameter("searchB");
       String bnameu=request.getParameter("updateB");
       String bnamed=request.getParameter("deleteB");

            if (sid=="") { sid="x"; }
            if (sname=="") { sname="x"; }
            if (pid=="") { pid="x"; }
            if (dob=="") { dob="x"; }
            if (cno=="") { cno="x"; }
 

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
                   PreparedStatement ps= conn.prepareStatement("insert into student_data_126 values(?,?,?,?,?)");
                   ps.setString(1,sid);
                   ps.setString(2,sname);
                   ps.setString(3,pid);
                   ps.setString(4,dob);
                   ps.setString(5,cno);
                   ps.executeQuery();
                   out.println("Data Inserted Successfully");
             }
                   else if ( bnames.equals("Search") && sid.length()==1 && sname.length()==1 )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from student_data_126");
                               while(rs.next())
                                 {
                                    out.print(rs.getString(1));
                                    out.print(", ");
                                    out.print(rs.getString(2));
                                    out.print(", ");
                                    out.print(rs.getString(3));
                                    out.print(", ");
                                    out.print(rs.getString(4));
                                    out.print(", ");
                                    out.print(rs.getString(5));
                                    out.print("<br>");
                                 }
                          }
                  else if ( bnames.equals("Search") && sid.length()>1 && sname.length()==1 )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from student_data_126 where student_id='"+sid+"'");
                               while(rs.next())
                                 {
                                    out.print(rs.getString(1));
                                    out.print(", ");
                                    out.print(rs.getString(2));
                                    out.print(", ");
                                    out.print(rs.getString(3));
                                    out.print(", ");
                                    out.print(rs.getString(4));
                                    out.print(", ");
                                    out.print(rs.getString(5));
                                    out.print("<br>");
                                 }
                          }
                  else if ( bnames.equals("Search") && sname.length()>1 && sid.length()==1 )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from student_data_126 where name='"+sname+"'");
                               while(rs.next())
                                 {
                                    out.print(rs.getString(1));
                                    out.print(", ");
                                    out.print(rs.getString(2));
                                    out.print(", ");
                                    out.print(rs.getString(3));
                                    out.print(", ");
                                    out.print(rs.getString(4));
                                    out.print(", ");
                                    out.print(rs.getString(5));
                                    out.print("<br>");
                                 }
                          }

                  else if ( bnames.equals("Search") && sname.length()>1 && sid.length()>1 )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from student_data_126 where student_id='"+sid+"'");
                               while(rs.next())
                                 {
                                    out.print(rs.getString(1));
                                    out.print(", ");
                                    out.print(rs.getString(2));
                                    out.print(", ");
                                    out.print(rs.getString(3));
                                    out.print(", ");
                                    out.print(rs.getString(4));
                                    out.print(", ");
                                    out.print(rs.getString(5));
                                    out.print("<br>");
                                 }
                          }
                  else if ((bnameu.equals("Update")) && (sid.length()>1) && (sname.length()>1) )
                          {
                               PreparedStatement ps= conn.prepareStatement("update student_data_126 set date_of_birth=?,name=?,program_id=?,cell_no=? where student_id='"+sid+"'");
                               ps.setString(1,dob);
                               ps.setString(2,sname);
                               ps.setString(3,pid);
                               ps.setString(4,cno);
                               ps.executeQuery();
                               out.print("Data Updated based on the Program ID");;
                          }
                  else if ( bnamed.equals("Delete") && sid.length()>1)
                         {
                            Statement st = conn.createStatement();
                            ResultSet rs = st.executeQuery("delete from student_data_126 where student_id='"+sid+"'");
                            out.print("Data Deleted based on the Student ID Successfully");
                         }
          }
                catch(Exception e)
             {
               out.println(e);
             }
%>
           </br>
         <a href="student.html">Back</a>
</body>
</html>