
import java.util.*;
import java.sql.*;

import javax.activation.*;
import javax.mail.*;
import javax.mail.internet.*; 


public class emailpackage
{
  public int sendEmail(String email,String msg ,String sub)
   { 

    try{
      final String sourceEmail="pokhrelsandeep2@gmail.com";
    final String password="$$##@@11HHSSEERRUU$$";
   
   Properties props=new Properties();
   props.put("mail.smtp.host","smtp.gmail.com");
   props.put("mail.smtp.port","587");
   props.put("mail.smtp.auth","true");
   props.put("mail.smtp.starttls.enable","true");
  // System.out.println(email);System.out.println(msg);System.out.println(sub);

  Authenticator authentication = new Authenticator()
   {
   protected PasswordAuthentication getPasswordAuthentication()
        { 
           return new PasswordAuthentication(sourceEmail,password);
         }
   };

  Session session=Session.getInstance(props,authentication);
   Message message=new MimeMessage(session);
  message.setFrom(new InternetAddress(sourceEmail));
  message.setRecipients(Message.RecipientType.TO,InternetAddress.parse(email));
  message.setSubject(sub);
  message.setContent(msg,"text/html;charset=utf-8");
  Transport.send(message);
     
   }catch(Exception e){System.out.println(e); return 0;}
    
    return 1; 
   }
} 