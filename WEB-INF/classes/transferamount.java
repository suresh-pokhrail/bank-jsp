import java.io.*;
import javax.servlet.http.*;
import javax.servlet.*;
import java.sql.*;
public class transferamount extends HttpServlet
{
  public void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException,IOException
   {
     try
       {
         StringBuffer datatosend=new StringBuffer(1024);
          datatosend.append("<?xml version=\"1.0\"?>");
          datatosend.append("<data>");
 
         String accountno_to_search=req.getParameter("accountno_to_search");
         // String to_accountno_to_search=req.getParameter("to_accountno_to_search");
        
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
                   datatosend.append("</account_type>").append("<balance>").append(rt.getInt("balance")).append("</balance>").append("<accno>");
                   datatosend.append(accountno_to_search).append("</accno>").append("</member>");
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
 {              emailpackage obj=new emailpackage();
   try
      {
        String html_accno=req.getParameter("accountno_to_search");
         
        String html_accnot=req.getParameter("to_accountno_to_search"); 
        String html_remarkf=req.getParameter("remark")+"/to/"+html_accnot; 
         String html_remarkt=req.getParameter("remark")+"/from/"+html_accno; 
        

          int transfer_amount=Integer.parseInt(req.getParameter("transfer_amount"));

      
             if(html_accno.length()==0)
            {
              res.getWriter().write("Please Search Sender Account No.");
                return ;
            }
             if(html_accnot.length()==0)
            {
              res.getWriter().write("Please Search Reciever Account No.");
                return ;
            }
        
 
          
          transfer_amount=Math.round(transfer_amount);
  
           if(transfer_amount<=0)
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
    rt=st.executeQuery("select name,balance,email from account where accno="+html_accno);
	rt.next();
	int balance1=rt.getInt("balance");
        String femail=rt.getString("email");
       String fname=rt.getString("name");
  	//System.out.println(balance1);

	balance1=balance1-transfer_amount;
       rt.close();
    
    rt=st.executeQuery("select name,balance,email from account where accno="+html_accnot);
	rt.next();
	int balance2=rt.getInt("balance");
         String toemail=rt.getString("email");
          String toname=rt.getString("name");
  	//System.out.println(balance2);
	balance2=balance2+transfer_amount;
       rt.close();
    
            
 
    StringBuffer query=new StringBuffer();
    query.append("update account set balance=balance-").append(transfer_amount);
    query.append(" where accno=").append(html_accno);
     st.executeUpdate(query.toString());
     System.out.println(query.toString());
    query.delete(0,query.length());
    
    query.append("update account set balance=balance+").append(transfer_amount);
    query.append(" where accno=").append(html_accnot);
    st.executeUpdate(query.toString());
     System.out.println(query.toString());
    query.delete(0,query.length());
    query.append("insert into transaction (accno,date,time,deposit,withdraw,balance,remark)").append("values (").append(html_accno).append(",curdate(),curtime(),");
     query.append("0,").append(transfer_amount).append(",").append(balance1).append(",'").append(html_remarkf).append("')");

    System.out.println(query.toString());
    st.executeUpdate(query.toString());

    query.delete(0,query.length());
    query.append("insert into transaction (accno,date,time,deposit,withdraw,balance,remark)").append("values (").append(html_accnot).append(",curdate(),curtime(),");
     query.append(transfer_amount).append(",0,").append(balance2).append(",'").append(html_remarkt).append("')");

    System.out.println(query.toString());
    st.executeUpdate(query.toString());
   

       String tomsg=("Recieved  of RS."+transfer_amount+"   in your Account  "+html_accnot+"("+toname+"). From Account no. "+html_accno+"("+fname+") And your Available Balance is  Rs."+balance2);
       String tosub = ("Transfer Amount");
         		
       int tocheck=obj.sendEmail(toemail,tomsg,tosub);
         
       String fmsg=("Successfully Transfer of RS."+transfer_amount+"  To Account no. "+html_accnot+"("+toname+"). from your Account no. "+html_accno+"("+fname+") And your Available Balance is  Rs."+balance1);
       String fsub = ("Transfer Amount");
         		
       int fcheck=obj.sendEmail(femail,fmsg,fsub);
         if(tocheck==1  && fcheck==1)
           {
           }else
           {  res.getWriter().write("Email not Send ,\t");
           }
                  res.setContentType("text/html");
                  res.setHeader("Cache-Control","no-cache");
                  res.setHeader("Pragma","no-cache");
                  res.setDateHeader("Expires",0);

                 res.getWriter().write(":::::Successfully Executed");
                 res.getWriter().flush();

      }catch(Exception e){ System.out.println(e); }
 }//dopost
}//class
    

    