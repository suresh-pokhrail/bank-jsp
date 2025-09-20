import java.io.*;
import javax.servlet.http.*;
import javax.servlet.*;
import java.sql.*;
public class deleteaccount extends HttpServlet
{
  public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException,IOException
   {   //System.out.println("hy");
     try
       {
         StringBuffer datatosend=new StringBuffer(1024);
          datatosend.append("<?xml version=\"1.0\"?>");
          datatosend.append("<data>");
 
         String accountno_to_search=req.getParameter("accountno_to_search");
         System.out.println(accountno_to_search); 
         
          Connection con=null;
          Statement st=null;
          ResultSet rt=null;
      /*Class.forName("com.mysql.jdbc.Driver");
		con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","root");*/
		
		 con = get_connect.get_con();
          st=con.createStatement();
         
          rt=st.executeQuery("select name,account_type,balance from account where accno="+accountno_to_search);
           while(rt.next())
           {
            datatosend.append("<member>");
            datatosend.append("<name>").append(rt.getString("name")).append("</name>").append("<account_type>").append(rt.getString("account_type"));
            datatosend.append("</account_type>").append("<balance>").append(rt.getInt("balance")).append("</balance>").append("<accno>").append(accountno_to_search);
            datatosend.append("</accno>").append("</member>");
           }
           rt.close();
           st.close();
           con.close();
         
            datatosend.append("</data>");
                                     res.setContentType("text/xml");
                                     res.setHeader("Cache-Control","no-cache");
                                     res.setHeader("Pragma","no-cache");
                                     res.setDateHeader("Expires",0);
   
                                     res.getWriter().write(datatosend.toString());
                                     res.getWriter().flush();

           } catch(Exception e){ System.out.println(e);}
    }  //doGet

public void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
 {
   try
      {
        String html_accno=req.getParameter("accno");
        
        
  
     Connection con=null;
     Statement st=null;
     ResultSet rt=null;
   /*Class.forName("com.mysql.jdbc.Driver");
		con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","root");*/
		
		 con = get_connect.get_con();
    Class.forName("com.mysql.jdbc.Driver");
    con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","root");
    st=con.createStatement();
 
    StringBuffer query=new StringBuffer();
    query.append("delete from account where accno=").append(html_accno);
    
    st.executeUpdate(query.toString());
    
    query.delete(0,query.length());
    query.append("delete from transaction where accno=").append(html_accno);

    System.out.println(query.toString());
    st.executeUpdate(query.toString());
   
                  res.setContentType("text/html");
                  res.setHeader("Cache-Control","no-cache");
                  res.setHeader("Pragma","no-cache");
                  res.setDateHeader("Expires",0);

                 res.getWriter().write("Successfully Executed");
                 res.getWriter().flush();

      }catch(Exception e){ System.out.println(e); }
 }//dopost
}//class
    

    