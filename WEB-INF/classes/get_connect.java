import java.io.*;
import javax.servlet.http.*;
import javax.servlet.*;
import java.util.*;
import java.sql.*;

public class get_connect extends HttpServlet
{
	public static Connection  get_con()
    {
    	Connection con=null;
 	   	 try
 	   	 {
 	   	 	Class.forName("com.mysql.jdbc.Driver");
			con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","");
		
     	 }
     	 catch(Exception e)
     	  {
     	  	
	       
     	  }
 	   
 	    return con;
    }
}