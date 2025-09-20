import java.io.*;
import javax.servlet.http.*;
import javax.servlet.*;
import java.sql.*;
public class depositamount extends HttpServlet
{
  public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException,IOException
   {      
        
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
       emailpackage obj = new emailpackage();
   try
      {
        String html_accno=req.getParameter("accno");
        String html_remark=req.getParameter("remark");
        int html_deposit_amount=Integer.parseInt(req.getParameter("new_deposit_amount"));

      
             if(html_accno.length()==0)
            {
              res.getWriter().write("Please Search Account No.");
                return ;
            }
        
 
          
          html_deposit_amount=Math.round(html_deposit_amount);
  
           if(html_deposit_amount<=0)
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
   	
       rt=st.executeQuery("select balance,email from account where accno="+html_accno);
	rt.next();
	int balance=rt.getInt("balance");
         String email=rt.getString("email");
  	//System.out.println(balance);
	balance=balance+html_deposit_amount;

    rt.close();
    StringBuffer query=new StringBuffer();
    query.append("update account set balance=balance+").append(html_deposit_amount);
    query.append(" where accno=").append(html_accno);
    
    st.executeUpdate(query.toString()); 

    

    query.delete(0,query.length());
    query.append("insert into transaction (accno,date,time,deposit,withdraw,balance,remark)").append("values (").append(html_accno).append(",curdate(),curtime(),");
     query.append(html_deposit_amount).append(",0,").append(balance).append(",'").append(html_remark).append("')"); 
   

    System.out.println(query.toString());
    st.executeUpdate(query.toString());
   
   rt.close();
   st.close();
   con.close();     

    String msg=("Successfully Deposit RS."+html_deposit_amount+"   in your account  "+html_accno+". And your Available Balance is  Rs."+balance);
       String sub = ("Deposit Amount");
         		
       int check=obj.sendEmail(email,msg,sub);
         if(check==1)
           {
           }else
           {  res.getWriter().write("Email not Send,");
           }
    
        res.setContentType("text/html");
                  res.setHeader("Cache-Control","no-cache");
                  res.setHeader("Pragma","no-cache");
                  res.setDateHeader("Expires",0);

                 res.getWriter().write(":::::::Successfully Executed");
                 res.getWriter().flush();
 
            
      }catch(Exception e){ System.out.println(e); }
 }//dopost
}//class
    

    