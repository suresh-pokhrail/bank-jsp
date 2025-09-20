import java.io.*;
import javax.servlet.http.*;
import javax.servlet.*;
import java.sql.*;

public class loan_approved extends HttpServlet {
    public void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
    { 
       emailpackage obj = new emailpackage();
       StringBuffer query = new StringBuffer(256);
       
		Connection con=null;
		Statement st=null;
		ResultSet rt=null;
     try
      {
      	String sno=req.getParameter("sno");
      	int status=Integer.parseInt(req.getParameter("status"));
      	int accno=0,loan_amount=0;
      	
		 /*Class.forName("com.mysql.jdbc.Driver");
		con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","root");*/
		
		 con = get_connect.get_con();
		st=con.createStatement();
      	if(status == 1)
		{
			//user,user_remark,user_date,user_time
			query.delete(0,query.length());
			query.append("update loan_apply set status=1, user='Admin',appr_rej_date=curdate(),appr_rej_time=curtime()  where sno="+sno );  ///o=pending,1=approved,2=rejected
			
			
			//System.out.println(query.toString());
			st.executeUpdate(query.toString());
			
			
			rt=st.executeQuery("select accno,loan_amount from loan_apply  where sno="+sno );
			while(rt.next())
			{
			accno = rt.getInt("accno");
			loan_amount= rt.getInt("loan_amount");
			}
			rt.close();
			
			rt=st.executeQuery("select balance,email from account where accno="+accno);
			rt.next();
			int balance=rt.getInt("balance");
			String email=rt.getString("email");
			//System.out.println(balance);
			balance=balance+loan_amount;
			
			rt.close();
			
			query.delete(0,query.length());
			query.append("update account set balance=balance+").append(loan_amount);
			query.append(" where accno=").append(accno);
			
			st.executeUpdate(query.toString()); 
			
			
			
			query.delete(0,query.length());
			query.append("insert into transaction (accno,date,time,deposit,withdraw,balance,remark)").append("values (").append(accno).append(",curdate(),curtime(),");
			query.append(loan_amount).append(",0,").append(balance).append(",'loan Amount')"); 
			
			
			System.out.println(query.toString());
			st.executeUpdate(query.toString());
			
			st.close();
			con.close();     
			
			res.setContentType("text/html");
			res.setHeader("Cache-Control","no-cache");
			res.setHeader("Pragma","no-cache");
			res.setDateHeader("Expires",0);
			
			res.getWriter().write("1");
			res.getWriter().flush();
		}//if(status == 1)
		if(status == 2)
		{
				//user,user_remark,user_date,user_time
			query.delete(0,query.length());
			query.append("update loan_apply set status=2,user='Admin',appr_rej_date=curdate(),appr_rej_time=curtime(),remark='NO Loan Issued'  where sno="+sno );  ///o=pending,1=approved,2=rejected
			
			//System.out.println(query.toString());
			st.executeUpdate(query.toString());
			
			res.setContentType("text/html");
			res.setHeader("Cache-Control","no-cache");
			res.setHeader("Pragma","no-cache");
			res.setDateHeader("Expires",0);
			
			res.getWriter().write("2");
			res.getWriter().flush();
		}//if(status == 2)
            
      }catch(Exception e){ System.out.println(e); }
 }// dopost
}// class
