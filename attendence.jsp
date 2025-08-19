<html>
<body>
<%@ page import = "java.sql.*" %>

<%
       String sid=request.getParameter("studentid");
       String cid=request.getParameter("code");
       String tid=request.getParameter("teacherid");
       String doa=request.getParameter("dateofattendence");
       String semester=request.getParameter("semester");
       String present=request.getParameter("present");


       String bnamei=request.getParameter("insertB");
       String bnames=request.getParameter("searchB");
       String bnameu=request.getParameter("updateB");
       String bnamed=request.getParameter("deleteB");

            if (sid=="") { sid="x"; }
            if (cid=="") { cid="x"; }
            if (tid=="") { tid="x"; }
            if (doa=="") { doa="x"; }
            if (semester=="") { semester="x"; }
            if (present=="") { present="x"; }
 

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
                   PreparedStatement ps= conn.prepareStatement("insert into attendence_126 values(?,?,?,?,?,?)");
                   ps.setString(1,sid);
                   ps.setString(2,cid);
                   ps.setString(3,tid);
                   ps.setString(4,doa);
                   ps.setString(5,semester);
                   ps.setString(6,present);
                   ps.executeQuery();
                   out.println("Data Inserted Successfully");
             }
                   else if ( bnames.equals("Search") && sid.length()==1 && cid.length()==1 && tid.length()==1 )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from attendence_126");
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
                                    out.print(", ");
                                    out.print(rs.getString(6));
                                    out.print("<br>");
                                 }
                          }
                  else if ( bnames.equals("Search") && sid.length()>1 && cid.length()==1 && tid.length()==1 )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from attendence_126 where student_id='"+sid+"'");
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
                                    out.print(", ");
                                    out.print(rs.getString(6));
                                    out.print("<br>");
                                 }
                          }
                  else if ( bnames.equals("Search") && sid.length()>1 && cid.length()>1 && tid.length()==1 )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from attendence_126 where code='"+cid+"'");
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
                                    out.print(", ");
                                    out.print(rs.getString(6));
                                    out.print("<br>");
                                 }
                          }

                  else if ( bnames.equals("Search") && sid.length()>1 && cid.length()==1 && tid.length()>1  )
                          {
                               Statement st = conn.createStatement();
                               ResultSet rs = st.executeQuery("select * from attendence_126 where teacher_id='"+tid+"'");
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
                                    out.print(", ");
                                    out.print(rs.getString(6));
                                    out.print("<br>");
                                 }
                          }
                  else if (bnameu.equals("Update") && sid.length()>1 )
                          {
                              PreparedStatement ps= conn.prepareStatement("update attendence_126 set present=? where student_id='"+sid+"'"+"and code='"+cid+"'"+"and teacher_id='"+tid+"'"+"and date_of_attendence='"+doa+"'"+"and semester='"+semester+"'");
                               ps.setString(1,present);
                               ps.executeQuery();
                               out.print("Data Updated based on the Program ID");
                          }
                  else if (bnamed.equals("Delete") && sid.length()>1)
                         {
                            Statement st = conn.createStatement();
                            ResultSet rs = st.executeQuery("delete from attendence_126 where student_id='"+sid+"'");
                            out.print("Data Deleted based on the Student ID Successfully");
                         }
          }
                catch(Exception e)
             {
               out.println(e);
             }
%>
           </br>
         <a href="attendence.html">Back</a>
</body>
</html>