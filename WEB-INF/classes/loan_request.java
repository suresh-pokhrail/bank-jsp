import java.io.*;
import javax.servlet.http.*;
import javax.servlet.*;
import java.sql.*;

public class loan_request extends HttpServlet {
    public void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
    { 
       emailpackage obj = new emailpackage();
       StringBuffer query = new StringBuffer(256);
     try
      {
      	
        String loan_issued_for=req.getParameter("loan_issued_for");
        String length_of_time=req.getParameter("length_of_time");

        String html_accno=req.getParameter("accno");
        String html_remark=req.getParameter("remark");
        int desired_amount=Integer.parseInt(req.getParameter("desired_amount"));

      
        if(html_accno.length()==0)
        {
              res.getWriter().write("Please Search Account No.");
                return ;
        }
        
 
          
          desired_amount=Math.round(desired_amount);
  
           if(desired_amount<=0)
             {
              res.getWriter().write("Greater Number is Required");
              return;
             }
   
        
  
     Connection con=null;
     Statement st=null;
     ResultSet rt=null;
   /*Class.forName("com.mysql.jdbc.Driver");
		con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","root");*/
		
		 con = get_connect.get_con();
    st=con.createStatement();
   	
       
    
//user,user_remark,user_date,user_time
    query.delete(0,query.length());
    query.append("insert into loan_apply (accno,date,time,loan_amount,loan_type,loan_duration,remark,status)").append("values (").append(html_accno).append(",curdate(),curtime(),");
     query.append(desired_amount).append(","+loan_issued_for+",").append(length_of_time).append(",'").append(html_remark).append("',0)");  ///o=pending,1=approved,3=rejected
   

    //System.out.println(query.toString());
    st.executeUpdate(query.toString());
   
   rt.close();
   st.close();
   con.close();     
    
	res.setContentType("text/html");
	res.setHeader("Cache-Control","no-cache");
	res.setHeader("Pragma","no-cache");
	res.setDateHeader("Expires",0);
	
	res.getWriter().write("Successfully Requested");
	res.getWriter().flush();
 
            
      }catch(Exception e){ System.out.println(e); }
 }// dopost
}// class
