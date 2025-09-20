import java.io.*;
import javax.servlet.http.*;
import javax.servlet.*;
import java.util.*;
import java.sql.*;

import javax.activation.*;
import javax.mail.*;
import javax.mail.internet.*;

import org.apache.commons.fileupload.servlet.ServletFileUpload;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.*;

public class createaccount extends HttpServlet
{
	public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException,IOException
       	{
	String name=null;	 //req.getParameter("name");	
	String phoneno=null;	//req.getParameter("phoneno");
	String gender=null;	//req.getParameter("gender");
	String address=null;	//req.getParameter("address");
	String ssno=null;	//req.getParameter("ssno");
	String account_type=null;	//req.getParameter("account_type");
	String dob=null;	//req.getParameter("dob");
	String qualification="";
        String email=null;
		String qualification_10th=null;	//req.getParameter("qualification_10th");
		String qualification_12th=null;	//req.getParameter("qualification_12th");
		String qualification_graduate=null;	//req.getParameter("qualification_graduation");
		String qualification_postgraduate=null;	//req.getParameter("qualification_postgraduation");
		String qualification_phd=null;	//req.getParameter("qualification_phd");
             String Success=null;
         emailpackage obj = new emailpackage();
        
	FileItemFactory factory = new DiskFileItemFactory();
	ServletFileUpload upload=new ServletFileUpload(factory);
	List items = null;

	Iterator itr = null;
          int accno=1;
	try
	{
         

	

	Connection con=null;
	Statement st=null;
	ResultSet rt=null;



		/*Class.forName("com.mysql.jdbc.Driver");
		con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","root");*/
		
		con = get_connect.get_con();
		st=con.createStatement();
		rt=st.executeQuery("select max(accno) from account");
		rt.next();
		accno=rt.getInt(1);    //getInt(1);  //or
               	rt.close();
                accno=accno+1;         
	items= upload.parseRequest(req);
	itr=items.iterator();

		while(itr.hasNext())
		{
		  FileItem item=(FileItem) itr.next();
		
		    if(item.isFormField())
		      {
		       String name1 = item.getFieldName();
		       String value = item.getString();
		
			if(name1.equals("name"))
			{
			name=value;
			}
		

			if(name1.equals("phoneno"))
			{
			phoneno=value;
			}


			if(name1.equals("gender"))
			{
			gender=value;
			}


			if(name1.equals("address"))
			{
			address=value;
			}

			if(name1.equals("ssno"))
			{
			ssno=value;
			}


			if(name1.equals("account_type"))
			{
			account_type=value;
			}


			if(name1.equals("dob"))
			{
			dob=value;
			}		


			if(name1.equals("qualification_10th"))
			{
			qualification_10th=value;
			}


			if(name1.equals("qualification_12th"))
			{
			qualification_12th=value;
			}


			if(name1.equals("qualification_graduate"))
			{
			qualification_graduate=value;
			}


			if(name1.equals("qualification_postgraduate"))
			{
			qualification_postgraduate=value;
			}
	

			if(name1.equals("qualification_phd"))
			{
			qualification_phd=value;
			}
                 
			if(name1.equals("email"))
			{
			email=value;
			}
                     
		   }//if
		  else
		  {
		   String itemName = item.getName();
		   String fileName = "D:\\tomcat\\webapps\\firstapp\\images\\"+accno+".jpg";

		  File savedFile = new File(fileName);
 		 item.write(savedFile);
 
        	   }		

		
	}//while
		


//condition

                     if(name.length()==0)
			{
			res.getWriter().write("**Name Required***");
			return;
			}
			if(name.length()>45)
			{
			res.getWriter().write("***Name Length Exceeds***");
			return;
			}
			

			for(int i=0;i<name.length();i++)
			{
			 char ch=name.charAt(i);
			if((ch>='a'&&ch<='z')||(ch>='A'&&ch<='Z')||(ch==' '))
			{}			
			else
			{
				res.getWriter().write("***Invalid Character In Name***");			
				return;
                        }
		
		}//for

                 if(phoneno.length()==0)
			{
			res.getWriter().write("**phoneno Required***");
			return;
			}
			if(phoneno.length()>14)
			{
			res.getWriter().write("***phoneno Length Exceeds***");
			return;
			}
                        if(phoneno.length()<10)
			{
			res.getWriter().write("***phoneno incomplete***");
			return;
			}
			

			for(int i=0;i<phoneno.length();i++)
			{
			 char ch=phoneno.charAt(i);
			if( (ch>='0' && ch<='9') || (ch=='+') )
			{}			
			else
			{
				res.getWriter().write("***Invalid Character In phoneno***");			
				return;
                        }
		}//for
   
                
                if(gender==null) {
			res.getWriter().write("**gender Required***");
			return;
			}
                      


              if(qualification_10th == null){
                     if(qualification_12th == null) {
                          if(qualification_graduate== null){ 
                               if(qualification_postgraduate== null){
                                  if(qualification_phd== null) {
                                     
                    			res.getWriter().write("**Qualification Required***");
			                 return;
                      			
                                      }
                                   }
                                 }
                               }
                             }

               if(address.length()==0)
			{
			res.getWriter().write("**address Required***");
			return;
			}
			if(address.length()>45)
			{
			res.getWriter().write("***address Length Exceeds***");
			return;
			}
			

			for(int i=0;i<address.length();i++)
			{
			char ch=address.charAt(i);
			if((ch>='a'&&ch<='z')||(ch>='A'&&ch<='Z')||(ch==',') ||(ch=='/')||(ch==' ') || (ch>='0'&&ch<='9'))
			{}			
			else
			{
				res.getWriter().write("***Invalid Character In address***");			
				return;
                        }
		
		}//for
                   if(ssno.length()==0)
			{
			res.getWriter().write("**Aadhar Required***");
			return;
			}
			if(ssno.length()>16)
			{
			res.getWriter().write("***Aadhar Length Exceeds***");
			return;
			}
                       if(ssno.length()<16)
			{
			res.getWriter().write("***Aadhar incomplete***");
			return;
			}
			

			for(int i=0;i<ssno.length();i++)
			{
			char ch=ssno.charAt(i);
			if(ch>='0' && ch<='9') 
			{}			
			else
			{
				res.getWriter().write("***Invalid Character In Aadhar***");			
				return;
                        }
		}//for

              if(email.length()==0)
			{
			res.getWriter().write("**email Required***");
			return;
			}
			
                      

			for(int i=0;i<ssno.length();i++)
			{
			char ch=ssno.charAt(i);
			if((ch>='a'&&ch<='z')||(ch>='A'&&ch<='Z')||(ch>='0' && ch<='9')|| (ch=='@') || (ch=='.')) 
			{}			
			else
			{
				res.getWriter().write("***Invalid Character In Aadhar***");			
				return;
                        }
         }//for



//condition




	if(qualification_10th!=null)
	qualification=qualification_10th;

	if(qualification_12th!=null)
	qualification=qualification+qualification_12th;

	if(qualification_graduate!=null)
	qualification=qualification+qualification_graduate;

	if(qualification_postgraduate!=null)
	qualification=qualification+qualification_postgraduate;

	if(qualification_phd!=null)
	qualification=qualification+qualification_phd;
	//System.out.println(qualification);

		StringBuffer query=new StringBuffer(512);
 	
		query.append("insert into account (accno,name,phoneno,gender");
		query.append(",address,ssno,account_type,dob,qualification,email) values (");
		query.append(accno).append(",'").append(name).append("','");
		query.append(phoneno).append("','").append(gender).append("','");
		query.append(address).append("','").append(ssno).append("','");
		query.append(account_type).append("','").append(dob).append("','");
		query.append(qualification).append("','").append(email).append("')");
		//System.out.println(query);
		st.executeUpdate(query.toString());
		
		query.delete(0,query.length());
		query.ensureCapacity(280);
		query.append("insert into login (loginid,loginpwd,is_admin,accno) values ('").append(name).append("','").append(name).append("',0,"+accno+")");
//	System.out.println(query);
		st.executeUpdate(query.toString());
		
		
		st.close();
		con.close(); 
            String sub = ("Create Account");
          String msg=("Your Account Create Succesffuly,"+accno+" is your account no.");
         		
       int check=obj.sendEmail(email,msg,sub);
         if(check==1)
           {
              Success="Email Send";
           }else
           {   Success="Email Not Send";
           }
			
		
	PrintWriter out=res.getWriter();
	out.write("<html><body>Account succesfully created,Your Account Number is"+accno);
	out.write("<br>"+Success+"</body></html>");

 
}//try
catch(Exception e)
{
System.out.println(e);
}


	}//method
}//class
//>javac -cp '.;d:/lib/javax.activation-1.2.0.jar;D:/lib/servlet-api.jar;D:/lib/jsp-api.jar;D:/lib/commons-fileupload-/1.4.jar;D:/lib/mail.jar' createaccount.java	