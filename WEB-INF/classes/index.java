import java.io.*;
import javax.servlet.http.*;
import javax.servlet.*;
import java.sql.*;
public class index extends HttpServlet
{
  public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException,IOException
  {
   String html_loginid=req.getParameter("loginid");
           String html_loginpwd = req.getParameter("loginpassword");

          Connection con=null;
          Statement st=null;
          ResultSet rt=null;
        
          int found=0;
          try {
              /*Class.forName("com.mysql.jdbc.Driver");
		con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","root");*/
		
				con = get_connect.get_con();
		
              st=con.createStatement();
              rt= st.executeQuery("select loginid,loginpwd from login");
             
              while(rt.next())
              { 
                String db_loginid=rt.getString("loginid");
                String db_loginpwd=rt.getString("loginpwd");
              
                     if(db_loginid.equals(html_loginid))
                      {
                         if( db_loginpwd.equals(html_loginpwd))
                           {
                            found=1;
                            break;
                            }
                       }
             
              }//while
              rt.close();
              st.close();
              con.close();

         }catch(Exception e) 
          {
                System.out.println(e);
          }
           
          /* PrintWriter out=res.getWriter();

           out.write("<html><body>Message from server, You Enter login id"+ html_loginid);
           out.write(",Password"+html_loginpwd); */
       
         if(found==1)
         {
           RequestDispatcher rd =req.getRequestDispatcher("/WEB-INF/menu1.jsp");
           rd.forward(req,res);
         }
         else{
               RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/failure.jsp");         
               rd.forward(req,res);
             }



        }
}

//javac -cp '.;D:/lib/servlet-api.jar:D:/lib/jsp-api.jar' index.java