import java.io.*;
import javax.servlet.http.*;
import javax.servlet.*;
import java.sql.*;

public class menu extends HttpServlet
{
  public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException,IOException
  {
    
   if(req.getParameter("createaccount")!=null)
      {
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/createaccount.jsp");         
               rd.forward(req,res);
          return;
      }
   if(req.getParameter("depositamount")!=null)
      {
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/depositamount.jsp");         
               rd.forward(req,res);
          System.out.println("alert");
         return;
      }
       if(req.getParameter("depositamount1")!=null)
      {
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/depositamount1.jsp");         
               rd.forward(req,res);
          System.out.println("alert");
         return;
      }
   if(req.getParameter("withdrawamount")!=null)
      {
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/withdrawamount.jsp");         
               rd.forward(req,res);
            return;
      }
      if(req.getParameter("withdrawamount1")!=null)
      {
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/withdrawamount1.jsp");         
               rd.forward(req,res);
            return;
      }
   if(req.getParameter("ministatement")!=null)
      {
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/ministatement.jsp");         
               rd.forward(req,res);
           return;
      }
      if(req.getParameter("ministatement1")!=null)
      {
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/ministatement1.jsp");         
               rd.forward(req,res);
           return;
      }
   if(req.getParameter("deleteaccount")!=null)
      {
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/deleteaccount.jsp");         
               rd.forward(req,res);
           return;
      }
   if(req.getParameter("memberlist")!=null)
      {  System.out.println("alert");
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/memberlist.jsp");         
               rd.forward(req,res);
       // System.out.println("alert");
           return;
      }  
   if(req.getParameter("transferamount")!=null)
      {
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/transferamount.jsp");         
               rd.forward(req,res);
           return;
      }
 if(req.getParameter("transferamount1")!=null)
      {
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/transferamount1.jsp");         
               rd.forward(req,res);
           return;
      }
      if(req.getParameter("loan_request")!=null)
      {
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/loan_request.jsp");         
               rd.forward(req,res);
           return;
      }
      if(req.getParameter("loan_approved")!=null)
      {
        RequestDispatcher rd=req.getRequestDispatcher("/WEB-INF/loan_approved.jsp");         
               rd.forward(req,res);
           return;
      }
 
  }
}

//javac -cp '.;D:/lib/servlet-api.jar:D:/lib/jsp-api.jar' menu.java