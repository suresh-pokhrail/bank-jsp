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
    <title>Delete Account</title>  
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
    
       var url="deleteaccount?accountno_to_search="+accno;
       
       xmlhttp=new XMLHttpRequest();
       xmlhttp.onreadystatechange=handleServerResponse;
       xmlhttp.open("GET",url,true);
       xmlhttp.send();
      // alert(url);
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
                 //alert(xmlhttp.responseText);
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
    <h1>Delete Account</h1>
 </div>
</div>
 <br>
 <br>
 <Section class="container-fluid" > 
   <table align="center" border=1>
  <tr><td>Enter Account no. :</td>
      <td><input class="form-control" type="text" onKeyUp="search_accno()" name="accountno_to_search" id="accountno_to_search"></td>
   </tr></table>

   <br><br><br>
  
  <table align="center">
  <tr><td>Account Name :</td>
  <td> <input class="form-control" type="text" value="" readonly="true" name="account_name" id="account_name"></td></tr>

  <tr><td>Account Type :</td>
  <td> <input class="form-control" type="text" value="" readonly="true" name="account_type" id="account_type"></td></tr>

  <tr><td>Balance :</td>
  <td> <input class="form-control" type="text" value="" readonly="true" name="balance" id="balance"></td></tr>

   <tr><td>Account No. :</td>
  <td> <input class="form-control" type="text" value="" readonly="true" name="accno" id="accno"></td></tr>
   </table>

 <br><br>
 <table border="0" align="center" cellpadding="4" cellspacing="4">
 <tr>

  <tr>
  <td align="left" vslign="top">
  <input class="btn" type="button" value="Proceed" onClick="delete_account()"></td></tr>
  </table>
</Section>
<br><br><br>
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
                    <a href="javascript:;">Suresh</a></p>
                </div>
            </div>
        </div><!-- end container -->
    </div><!-- end copyrights -->
    <!-- End Footer -->
  </div>
  </div>

<script type="text/javascript">
 function delete_account()
 {
   try
     {  
  
        var accno=document.getElementById("accountno_to_search").value;
       var con=confirm("Are you Sure want to continue");
       if(con==false)
        {  
          return false;
        }

        var url="deleteaccount?accno="+accno;
   
    alert(url);
   xmlhttp=new XMLHttpRequest();
   xmlhttp.onreadystatechange=handleServerRespose_delete;
   xmlhttp.open("POST",url,true);
   xmlhttp.send();

  }//try
  catch(e)
   {
    alert(e);
    return false;
   } 
}//function 

function handleServerRespose_delete()
{
 try
    {
     if(xmlhttp.readyState==4)
        {
          if(xmlhttp.status==200)
             {
               //alert(xmlhttp.responseText);
            
                 document.getElementById("account_name").value="";
                 document.getElementById("account_type").value="";
                 document.getElementById("balance").value="";
                 document.getElementById("accno").value="";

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



