<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%

String user= request.getParameter("loginid");
String loginpwd = request.getParameter("loginpassword");
int is_admin = 0,accno=0;
          Connection con=null;
          Statement st=null;
          ResultSet rt=null;
        
          int found=0;
          try {
              Class.forName("com.mysql.jdbc.Driver");
              con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","");
              st=con.createStatement();
              rt= st.executeQuery("select accno,is_admin from login where loginid='"+user+"'");
             
              while(rt.next())
              { 
                is_admin=rt.getInt("is_admin");
                accno = rt.getInt("accno");
              }//while
              rt.close();
              st.close();
              con.close();

     

         }catch(Exception e) 
          {
                System.out.println(e);
          }

%>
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
    <title>Welcome to Bank/menu</title>  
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

</head>


 <style>
.image {
  opacity: 1;
  display: block;

  transition: .5s ease;
  backface-visibility: hidden;
}

.image:hover{
  opacity: 0.5;
}
</style>
<body>


 <section id="home" class="main-banner parallaxie" style="background: url('img/bg.png');width: 100%;">
       <div class="heading" align=center>
	<h1>Welcome To bank Portal</h1>
     </div>

<form method=post action=menu>
<% if(is_admin==1)
{ %>
  <div class="container">
   <div class="p-5 row">             
   <div class="col-md-4 "> <input  class="image btn" type="submit"  style=" width:120px; height:120px ;background: url(img/ca.gif);border:0px; " value="" name=createaccount></div>
   <div class="col-md-4">  <input class="image btn" type=submit value=""  style=" width:120px; height:120px ;background: url(img/deposit.gif);border:0px; " name=depositamount></div>
   <div class="col-md-4"> <input class="image btn" type=submit value="" style=" width:120px; height:120px ;background: url(img/withdraw.gif);border:0px;"  name=withdrawamount></div>
   </div>
   </div>
 
  <div class="p-5 row px-md-n5" style="margin: -60px;">
   <div class="col-md-4" align="right">  <input class="image btn" type=submit value="" style=" width:160px; height:120px ;background: url(img/mini.gif);border:0px;" name=ministatement></div><div class="col-md-2" > </div>
   <div class="col-md-4" align="left" > <input class="image btn" type=submit value="" style=" width:140px; height:120px ;background: url(img/list.gif);border:0px;" name=memberlist></div>
   </div>

   <div class="p-5 row" style="margin: -60px;margin-left:20px ;">
   <div class="col-md-3" >  <input class="image btn" type=submit value="" style=" width:120px; height:130px ;background: url(img/transfer.gif);border:0px;" name=transferamount></div>
   
    <div class="col-md-3"> <input class="image btn" type=submit value="" style=" width:120px; height:140px ;background: url(img/delete.gif);border:0px;" name=deleteaccount>
    </div>
    <div class="col-md-3"> <input class="image btn" type=submit value="" style=" width:120px; height:120px ;background: url(img/loan_2.gif);border:0px;" name=loan_approved></div>
    <div class="col-md-3">  <input class="image btn" type=submit value="" style=" width:120px; height:130px ;background: url(img/loan_1.gif);border:0px;" name=loan_request></div>
</div>
</div>

<% } else { %>
<div class="col-md-4" style="justify-items: center;border-radius: 10px;"><h1 align="center"><%=user.toUpperCase()%></h1>   </div>
  <div class="container">
   <div class="p-5 row">     

   <div class="col-md-6">  <input class="image btn" type=submit value=""  style=" width:120px; height:120px ;background: url(img/deposit.gif);border:0px; " name=depositamount1></div>
   <div class="col-md-6"> <input class="image btn" type=submit value="" style=" width:120px; height:120px ;background: url(img/withdraw.gif);border:0px;"  name=withdrawamount1></div>
   </div>
   </div>
 
  <div class="p-5 row px-md-n5">
   <div class="col-md-4">  <input class="image btn" type=submit value="" style=" width:160px; height:120px ;background: url(img/mini.gif);border:0px;" name=ministatement1></div> 
   <div class="col-md-4">  <input class="image btn" type=submit value="" style=" width:120px; height:130px ;background: url(img/transfer.gif);border:0px;" name=transferamount1></div>

   <div class="col-md-4">  <input class="image btn" type=submit value="" style=" width:120px; height:130px ;background: url(img/loan_1.gif);border:0px;" name=loan_request></div>
</div>

<input type="hidden" name="user" id="user" value="<%=user%>">
<input type="hidden" name="accno" id="accno" value="<%=accno%>"> 
<% }  %>
</form>
 <div class="container" >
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
                    <a href="javascript:;">Suresh</a></p>
                </div>
            </div>
        </div><!-- end container -->
        </div><!-- end copyrights -->
    <!-- End Footer -->
  </div>
  </div>

</section>
</body>
</html>

