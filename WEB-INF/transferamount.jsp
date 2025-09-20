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
    <title>Transfer Amount</title>  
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


<script>
var xmlhttp=null;
function search_accno()
{
 try
    {
      var accno=document.getElementById("accountno_to_search").value;
      if(accno.length==0)
        return false;
    
       var url="transferamount?accountno_to_search="+accno;
   
       xmlhttp=new XMLHttpRequest();
       xmlhttp.onreadystatechange=handleServerResponse;
       xmlhttp.open("GET",url,true);
       xmlhttp.send();
     }
    catch(e){
    alert(e);
    return false;
   }
  }
 
function handleServerResponse()
{
 try
    {
         if(xmlhttp.readyState == 4)
           {
            if(xmlhttp.status ==200)
              {
                // alert(xmlhttp.responseText);
                 document.getElementById("account_name").value="";
                 document.getElementById("balance").value="";
                 document.getElementById("account_type").value="";
                 document.getElementById("accno").value="";
   
                var xx,j=0;
                var temp;
   var x=xmlhttp.responseXML.documentElement.getElementsByTagName("member");
    
                for(var i=0;i<x.length;i++)
                   {
                     xx=x[i].getElementsByTagName("name");
                     var name=xx[0].firstChild.nodeValue;
                
                    xx=x[i].getElementsByTagName("account_type");
                     var account_type=xx[0].firstChild.nodeValue;
                    
                     xx=x[i].getElementsByTagName("balance");
                     var balance=xx[0].firstChild.nodeValue;
         
                       

                     xx=x[i].getElementsByTagName("accno");
                     var accno=xx[0].firstChild.nodeValue;
                  

                   document.getElementById("account_name").value=name;
                    document.getElementById("account_type").value=account_type;
                   document.getElementById("balance").value=balance;
                   document.getElementById("accno").value=accno;
                  }//for
              xmlhttp=null;
           }//if
        }//if
  }
  catch(e)
  {
   console.log(e);
   alert(e);
  }
}//function

function to_search_accno()
{
 try
    {
      var accno=document.getElementById("to_accountno_to_search").value;
      if(accno.length==0)
        return false;
    
       var url="transferamount?accountno_to_search="+accno;
   
       xmlhttp=new XMLHttpRequest();
       xmlhttp.onreadystatechange=handleServerResponse_to;
       xmlhttp.open("GET",url,true);
       xmlhttp.send();
     }
    catch(e){
    alert(e);
    return false;
   }
  }
 
function handleServerResponse_to()
{
 try
    {
         if(xmlhttp.readyState == 4)
           {
            if(xmlhttp.status ==200)
              {
                 //alert(xmlhttp.responseText);
                 document.getElementById("to_account_name").value="";
                 document.getElementById("to_balance").value="";
                 document.getElementById("to_account_type").value="";
                 document.getElementById("to_accno").value="";
   
                var xx,j=0;
                var temp;
   var x=xmlhttp.responseXML.documentElement.getElementsByTagName("member");
    
                for(var i=0;i<x.length;i++)
                   {
                     xx=x[i].getElementsByTagName("name");
                     var name=xx[0].firstChild.nodeValue;
                    //alert(name);
                
                    xx=x[i].getElementsByTagName("account_type");
                     var account_type=xx[0].firstChild.nodeValue;
                      
                     xx=x[i].getElementsByTagName("balance");
                     var balance=xx[0].firstChild.nodeValue;
                
                       
                     xx=x[i].getElementsByTagName("accno");
                     var accno=xx[0].firstChild.nodeValue;
                 
                   document.getElementById("to_account_name").value=name;
                    document.getElementById("to_account_type").value=account_type;
                 document.getElementById("to_balance").value=balance;
                   document.getElementById("to_accno").value=accno;
                  }//for
              xmlhttp=null;
           }//if
        }//if
  }
  catch(e)
  {
   console.log(e);
   alert(e);
  }
}//function
</script>

<style>
.btn{
color:darkblack;
}
.btn:hover{
    color:grey;
}
</style>
<body>
 <div class="container-fluid" style="background-color:grey">
 <div class="heading"  class="heading" align=center>
	<h1>Transfer Amount </h1>
 </div>
</div>
 <Section class="container"> 

<div class="container">
  <div class="p-3 row">
    <div class="col-md-6">
   <table align="center" border=1>
  <tr><td>Enter Sender Account no.</td>
      <td><input class="form-control"  type="text" onKeyUp="search_accno()" name="accountno_to_search" id="accountno_to_search"></td>
   </tr></table>
<br><br><br>
   <table align="center">
  <tr><td>Account Name :</td>
  <td><input class="form-control"  type="text" value="" readonly="true" name="account_name" id="account_name"></td></tr>

  <tr><td>Account Type :</td>
  <td> <input class="form-control"  type="text" value="" readonly="true" name="account_type" id="account_type"></td></tr>

  <tr><td>Balance :</td>
  <td><input class="form-control"  type="text" value="" readonly="true" name="balance" id="balance"></td></tr>

   <tr><td>Account No. :</td>
  <td> <input class="form-control"  type="text" value="" readonly="true" name="accno" id="accno"></td></tr>
   </table>
   </div>
 <div class="col-md-6">
 <table align="center" border=1>
  <tr><td>Enter Receiver Account no. :</td>
      <td><input class="form-control" class="form-control" type="text" onKeyUp="to_search_accno()" name="accountno_to_search" id="to_accountno_to_search"></td>
   </tr></table>

   <br><br><br>
  
  <table align="center">
  <tr><td>Account Name :</td>
  <td> <input class="form-control"  type="text" value="" readonly="true" name="to_account_name" id="to_account_name"></td></tr>

  <tr><td>Account Type :</td>
  <td><input class="form-control" type="text" value="" readonly="true" name="to_account_type" id="to_account_type"></td></tr>
 
    <tr><td>Balance :</td>
  <td> <input class="form-control"  type="text" value="" readonly="true" name="to_balance" id="to_balance"></td></tr>

   <tr><td>Account No. :</td>
  <td><input class="form-control" type="text" value="" readonly="true" name="to_accno" id="to_accno"></td></tr>
   </table>
  </div>
  </div>
</div>
 <br><br>



 <table border="0" align="center" cellpadding="4" cellspacing="4">
 <tr>
 <td >Enter Transfer Amount :</td>
 <td> <input  class="form-control" type="text" value="" name="transfer_amount" id="transfer_amount" maxlength="5">
  </td></tr>

 <tr>
 <td >Remark:</td>
 <td >
 <textarea class="form-control" id="remark" name="remark" rows="3" cols="25"></textarea>
  </td></tr>

  <tr>
  <td align="left" vslign="top">
  <input class="btn" type="button" value="Proceed" onClick="transfer_amount()"></td></tr>
  </table>
</section>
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
 function transfer_amount()
 {
   try
     {  
      var accno=document.getElementById("accountno_to_search").value;
     var to_accno=document.getElementById("to_accountno_to_search").value;
     var balance=document.getElementById("balance").value;
   var transfer_amount=document.getElementById("transfer_amount").value;
    
     if(Number(accno)==0)
            {
              alert("Please Search Sender Account No.");
              document.getElementById("accountno_to_search").focus();
              return false;
            }
  
     if(Number(to_accno)==0)
            {
              alert("Please Search Receiver Account No.");
              document.getElementById("to_accountno_to_search").focus();
              return false;
            }
     var transfer_amount=document.getElementById("transfer_amount").value;
          if(isNaN(transfer_amount))
            {
              alert("Numeric is required");
              document.getElementById("transfer_amount").focus();
              return false;
            }
  transfer_amount=Math.round(transfer_amount);
     document.getElementById("transfer_amount").value=transfer_amount;
  
           if(Number(transfer_amount)<=0)
             {
              alert("Greater Number is Required");
              document.getElementById("transfer_amount").focus();
              return false;
             }
    
           if(Number(transfer_amount)>Number(balance))
             {
              alert("Insuficient Balance");
              document.getElementById("transfer_amount").focus();
              return false;
             }
   
 var con=confirm("Are you Sure want to continue");
  if(con==false)
    {  
      return false;
     }

  var url="transferamount?accountno_to_search="+accno;
      url=url+"&to_accountno_to_search="+to_accno;
      url=url+"&transfer_amount="+transfer_amount;
      url=url+"&remark="+document.getElementById("remark").value;
   

   xmlhttp=new XMLHttpRequest();
   xmlhttp.onreadystatechange=handleServerRespose_transfer;
   xmlhttp.open("POST",url,true);
   xmlhttp.send();

  }//try
  catch(e)
   {
    alert(e);
    return false;
   } 
}//function 

function handleServerRespose_transfer()
{
 try
    {
     if(xmlhttp.readyState==4)
        {
          if(xmlhttp.status==200)
             {
               alert(xmlhttp.responseText);
            
                 document.getElementById("account_name").value="";
                 document.getElementById("account_type").value="";
                 document.getElementById("balance").value="";
                 document.getElementById("accno").value="";

                  document.getElementById("to_account_name").value="";
                 document.getElementById("to_account_type").value="";
                 document.getElementById("to_balance").value="";
                 document.getElementById("to_accno").value="";


                 document.getElementById("transfer_amount").value="";
                 document.getElementById("remark").value="";
                 document.getElementById("accountno_to_search").value="";
                 document.getElementById("to_accountno_to_search").value="";
    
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


