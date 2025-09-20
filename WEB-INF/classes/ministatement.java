import java.io.*;
import javax.servlet.http.*;
import javax.servlet.*;
import java.sql.*;
public class ministatement extends HttpServlet
{
  public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException,IOException
  {  
    try{
         StringBuffer datatosend=new StringBuffer(1024);
              datatosend.append("<?xml version=\"1.0\"?>");
              datatosend.append("<data>");

         String accountno_to_search=req.getParameter("accountno_to_search");
         Connection con=null;
         Statement st=null;
         ResultSet rt=null;
         /*Class.forName("com.mysql.jdbc.Driver");
		con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","root");*/
		
		 con = get_connect.get_con();
         st=con.createStatement();
         rt=st.executeQuery("select name,account_type,balance from account where accno="+ accountno_to_search);
      
        while(rt.next())
          {
           datatosend.append("<member>");
           datatosend.append("<name>").append(rt.getString("name")).append("</name>").append("<account_type>").append(rt.getString("account_type"));
           datatosend.append("</account_type>").append("<balance>").append(rt.getInt("balance")).append("</balance>").append("</member>");    
          }   
          rt.close();
          String query=("select date,time,deposit,withdraw,balance,remark from transaction where accno="+ accountno_to_search);
          rt=st.executeQuery(query);  
          
          while(rt.next())
          {
           datatosend.append("<transaction>");
           datatosend.append("<date>").append(rt.getString("date")).append("</date>").append("<time>").append(rt.getString("time")).append("</time>");
           datatosend.append("<deposit>").append(rt.getInt("deposit")).append("</deposit>").append("<withdraw>").append(rt.getInt("withdraw")).append("</withdraw>");              datatosend.append("<balance>").append(rt.getInt("balance")).append("</balance>");
            datatosend.append("<remark>").append(rt.getString("remark")).append("</remark>").append("</transaction>"); 
           //System.out.println(rt.getString("remark")+" l");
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
              

       }//try
       catch(Exception e){ System.out.println(e);}
  }//doget

}//class