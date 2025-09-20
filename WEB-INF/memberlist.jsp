<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>

<html>
<head>

<link href="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/css/bootstrap.min.css" rel="stylesheet" id="bootstrap-css">
<script src="//maxcdn.bootstrapcdn.com/bootstrap/4.1.1/js/bootstrap.min.js"></script>
<script src="//cdnjs.cloudflare.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>

<meta http-equiv="content-type" content="text/html;charset=utf-8" /> 
    <meta charset="utf-8">
    <!-- to tell Microsoft Internet Explorer to use the latest rendering engine ( edge )-->
    <!-- Mobile Metas -->
    <meta name="viewport" content="width=device-width, minimum-scale=1.0, maximum-scale=1.0, user-scalable=1.0">
    
    <!-- Site Metas -->
    <title>Member List of bank</title>  
    <meta name="keywords" content="">
    <meta name="description" content="">
    <meta name="author" content="">

    <!-- Site Icons -->
    <link rel="shortcut icon" href="img/bank.jpg" type="image/x-icon" />   
    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <!-- Site CSS -->
    <link rel="stylesheet" href="style.css">
    <!-- Responsive CSS -->
    <link rel="stylesheet" href="css/responsive.css">
	<script src="js/modernizr.js"></script> <!-- Modernizr is a JavaScript library that detects the features available in a user's browser.-->

<head>

<body style="background-color:lightgrey">
 <div class="container-fluid" style="background-color:grey">
 <div class="heading"  class="heading" align=center>
	<h1>Member List </h1>
 </div>
</div>
<section class="container-fluid">
<br><br>
<table class="table-hover" border="1" align="center" cellpadding="4" cellspacing="4">
<tr align="center" valign="top">

<td style="background-color:yellow" >Account no.</td>
<td style="background-color:yellow">Image</td>
<td style="background-color:yellow">Name</td>
<td style="background-color:yellow">Gender</td>
<td style="background-color:yellow">D.O.B</td>
<td style="background-color:yellow">PhoneNo.</td>
<td  style="background-color:yellow">Address</td>
<td style="background-color:yellow">Qualification</td>
<td style="background-color:yellow">Balance</td>
<td style="background-color:yellow">Email Address</td>
</tr>

<%
try 
   {
  
     Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","root");
     Statement st=con.createStatement();
    ResultSet rt=st.executeQuery("select accno,name,gender,dob,phoneno,address,qualification,balance,email from account order by accno");

    while(rt.next())
    {
     %>
     <tr> 
     <td style="background-color:white"><%=rt.getString("accno") %></td>
     <td ><img src="images\\<%=rt.getString("accno") %>.jpg" width=100 height=100></td>
     <td style="background-color:white"> <%=rt.getString("name") %></td>
     <td style="background-color:white"> <%=rt.getString("gender") %></td>
     <td style="background-color:white"> <%=rt.getString("dob") %></td>
     <td style="background-color:white"> <%=rt.getString("phoneno") %></td>
     <td style="background-color:white"> <%=rt.getString("address") %></td>
     <td style="background-color:white"> <%=rt.getString("qualification") %></td>
     <td style="background-color:white"> <%=rt.getInt("balance") %></td>
      <td style="background-color:white"> <%=rt.getString("email") %></td>
     </tr>
     <%
     }//while
   rt.close();
   st.close();
   con.close();
   }catch(Exception e){
     out.print(e);
    }
  %>
</table>
</section>
<br>
<div class="container-fluid" style="background-color:grey">
  <div class="row px-md-n5">
   <!-- Footer -->
       <div class="copyrights">
        <div class="container">
            <div class="footer-distributed">
                <div class="footer-left">
                
                    </p>
                    <p class="footer-company-name">All Rights Reserved. &copy; 
                        <script>document.write(new Date().getFullYear());</script> 
                         Design By : 
                    <b>Suresh</b></p>
                </div>
            </div>
        </div><!-- end container -->
    </div><!-- end copyrights -->
    <!-- End Footer -->
  </div>
  </div>
</body>
</html>