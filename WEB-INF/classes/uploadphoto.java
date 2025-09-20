import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import java.util.*;

import org.apache.commons.fileupload.servlet.ServletFileUpload;
 import org.apache.commons.fileupload.disk.DiskFileItemFactory;
 import org.apache.commons.fileupload.*;

public class uploadphoto extends HttpServlet
{
  public void doPost(HttpServletRequest req,HttpServletResponse res) throws IOException,ServletException
    { 
       String accountno=null;
     FileItemFactory factory = new DiskFileItemFactory();
     ServletFileUpload upload =new ServletFileUpload(factory);
     List items=null;
  
     Iterator itr=null;
     try{
         items=upload.parseRequest(req);
         itr=items.iterator();
  
         while(itr.hasNext())
         {
           FileItem item = (FileItem) itr.next();
              if(item.isFormField())
                { 
                  String name=item.getFieldName();
                  String value=item.getString();
                    if(name.equals("accountno"))
                       {
                        accountno=value;
                       }
                }
                else
                {
                  String itemName=item.getName();
                 String filename="D:\\Tomcat\\webapps\\firstapp\\image\\"+accountno+".jpg";
                     File savedFile = new File(filename);
                        item.write(savedFile);
                }
         }//while
          res.getWriter().print("Successfully Saved");
       }catch(Exception e)
       { System.out.println(e);}
} 
                }
             