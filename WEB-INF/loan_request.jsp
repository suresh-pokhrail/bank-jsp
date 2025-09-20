<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%

String user= request.getParameter("user");
String name = null;
String account_type = null;
String accno= request.getParameter("accno");

int balance = 0;
          Connection con=null;
          Statement st=null;
          ResultSet rt=null;
        
          int found=0;
          try {
              Class.forName("com.mysql.jdbc.Driver");
              con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","root");
              st=con.createStatement();
               rt=st.executeQuery("select accno,name,account_type,balance from account where accno='"+accno+"'");
           while(rt.next())
           {
            //accno=rt.getInt("accno");
            name=rt.getString("name");
            account_type=rt.getString("account_type");
            balance=rt.getInt("balance");
           }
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
    <title>Loan Request</title>  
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

<style>
.btn{
color:black!important;
background-color: blue;
}
.btn:hover{
    color:grey;
    background-color: lightblue;

}
</style>
<head>
<body>
 <div class="container-fluid" style="background-color:grey">
 <div class="heading"  class="heading" align=center>
	<h1>Loan Request</h1>
 </div>
</div>
<br>
<Section class="container"> 

   <br><br><br>
  
  <table  align="center" valign="top">
  <tr  align="center" valign="top"><td>Desired Amount:</td>
  <td> <input class="form-control" type="text" value=""  name="desired_amount" id="desired_amount" maxlength="5">
<br><br>
  </td></tr>

  <tr  align="center" valign="top"><td>Loan Issued For:</td>
  <td> 
    <select name="loan_issued_for" id="loan_issued_for" class="form-control">
        <option value="1">Business Launching</option>
        <option value="2">Home Improvement</option>
        <option value="3">House Buying</option>
        <option value="4">Investments</option>
        <option value="5">Education</option>
        <option value="6">Others</option>
    </select>
    <br><br>
    </td></tr>

    <tr ><td>Loan Length:</td>
      <td>
      <table align="center" valign="top">
        <tr >
          <td><input type="radio" name="length_of_time" id="length_of_time" value="5" class="form-control">5 Month </td>
          <td><input type="radio" name="length_of_time" id="length_of_time" value="15" class="form-control">15 Month</td>
          <td><input type="radio" name="length_of_time" id="length_of_time" value="30" class="form-control">30 Month</td>
        </tr>
      </table>
      <br><br>
  </td></tr>
  <tr align="center" valign="top">
 <td >Remark:</td>
<td> <textarea class="form-control" id="remark" name="remark" rows="3" cols="25"></textarea>
  </td></tr>

  <tr>
  <td align="left" vslign="top">
  <input class="btn" type="button" value="Request" onClick="request_loan()"></td></tr>
  <input type="hidden" name="accno" id="accno" value="<%=accno%>" class="form-control">
  </table>
</section>
<br><br>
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

<script type="text/javascript">
 function request_loan()
 {
   try
     {  
       var accno=document.getElementById("accno").value;
           if(Number(accno)==0)
            {
              alert("Not Valid user");
              document.getElementById("accountno_to_search").focus();
              return false;
            }
  
     var desired_amount=document.getElementById("desired_amount").value;
          if(isNaN(desired_amount))
            {
              alert("Numeric is required");
              document.getElementById("desired_amount").focus();
              return false;
            }
            desired_amount=Math.round(desired_amount);
     document.getElementById("desired_amount").value=desired_amount;
  
           if(Number(desired_amount)<=0)
             {
              alert("Greater Number is Required");
              document.getElementById("desired_amount").focus();
              return false;
             }
             if(document.getElementById("loan_issued_for").selectedIndex < 0)
             {
                alert("Loan Issued For  is Required");
              document.getElementById("loan_issued_for").focus();
              return false; 
             }
            var loan_issued_for=document.getElementById("loan_issued_for").value;
            if(isNaN(loan_issued_for))
            {
              alert("Not Valid Type");
              document.getElementById("loan_issued_for").focus();
              return false;
            }

            var length_of_time= document.querySelector('input[name = "length_of_time"]:checked').value;;
            if(isNaN(loan_issued_for))
            {
              alert("Pick Given Month");
              document.getElementById("length_of_time").focus();
              return false;
            }



 var con=confirm("Are you Sure want to continue");
  if(con==false)
    {  
      return false;
     }

  var url="loan_request?accno="+accno;
      url=url+"&desired_amount="+desired_amount;
      url=url+"&loan_issued_for="+loan_issued_for;
      url=url+"&length_of_time="+length_of_time;
      url=url+"&remark="+document.getElementById("remark").value;
   

   xmlhttp=new XMLHttpRequest();
   xmlhttp.onreadystatechange=handleServerRespose_loan;
   xmlhttp.open("POST",url,true);
   xmlhttp.send();

  }//try
  catch(e)
   {
    alert(e);
    return false;
   } 
}//function 

function handleServerRespose_loan()
{
 try
    {
     if(xmlhttp.readyState==4)
        {
          if(xmlhttp.status==200)
             {
               alert(xmlhttp.responseText);
   
                 document.getElementById("desired_amount").value="";
                 document.getElementById("loan_issued_for").value="";
                 document.getElementById("length_of_time").value="";
                 document.getElementById("accno").value="";

                 document.getElementById("remark").value="";
                    xmlhttp=null;
              }
            }

      }//try
      catch(e)
       {
  
        alert(e);
       }
}
</script>

</body>
</html>
