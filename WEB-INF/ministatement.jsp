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
    <title>Mini Statement</title>  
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
        
        var url="ministatement?accountno_to_search="+accno;
         
        xmlhttp= new XMLHttpRequest();
        xmlhttp.onreadystatechange =handleServerResponse;
        xmlhttp.open("GET",url,true);
        xmlhttp.send();
       
     } catch(e){   alert(e); return false;}
}// function search_accno
function handleServerResponse()
{
  try
     {
       if(xmlhttp.readyState == 4)
         {
          if(xmlhttp.status == 200)
           {
              // console.log(xmlhttp.responseText);
               //alert(xmlhttp.responseText);
               document.getElementById("account_name").value="";
               document.getElementById("account_type").value="";
               document.getElementById("balance").value="";

                var xx;
              
                var x=xmlhttp.responseXML.documentElement.getElementsByTagName("member");
                
               for(var i=0;i<x.length;i++)
                  {
                    xx=x[i].getElementsByTagName("name");
                    var name=xx[0].firstChild.nodeValue;
               
                    xx=x[i].getElementsByTagName("account_type");
                    var account_type=xx[0].firstChild.nodeValue;

                    xx=x[i].getElementsByTagName("balance");
                    var balance=xx[0].firstChild.nodeValue;
         
                    document.getElementById("account_name").value=name;
                    document.getElementById("account_type").value=account_type;
                    document.getElementById("balance").value=balance;
                  }
               

               var table=document.getElementById("idtable");
               var rowCount = table.rows.length;

               for(var loop=1;loop<rowCount;loop++)
                 table.deleteRow(1);

              var x=xmlhttp.responseXML.documentElement.getElementsByTagName("transaction");
               
              for(var i=0;i<x.length;i++)
                 {
                     xx=x[i].getElementsByTagName("date");
                    var date=xx[0].firstChild.nodeValue;
               
                    xx=x[i].getElementsByTagName("time");
                    var time=xx[0].firstChild.nodeValue;

                    xx=x[i].getElementsByTagName("deposit");
                    var deposit=xx[0].firstChild.nodeValue;

                    xx=x[i].getElementsByTagName("withdraw");
                    var withdraw=xx[0].firstChild.nodeValue;

                     xx=x[i].getElementsByTagName("balance");
                    var balance=xx[0].firstChild.nodeValue;
                       var remark=" ";
                    xx=x[i].getElementsByTagName("remark");
                    if(xx[0].firstChild!=null){
                    remark=xx[0].firstChild.nodeValue;}

                    tr=document.createElement("tr");
                    
                    td=document.createElement("td");
                     td.innerHTML=date;
                     tr.appendChild(td);

                    td=document.createElement("td");
                     td.innerHTML=time;
                     tr.appendChild(td);

                    td=document.createElement("td");
                     td.innerHTML=deposit;
                     tr.appendChild(td);

                    td=document.createElement("td");
                     td.innerHTML=withdraw;
                     tr.appendChild(td);

                    td=document.createElement("td");
                     td.innerHTML=balance;
                     tr.appendChild(td);

                    td=document.createElement("td");
                     td.innerHTML=remark;;
                     tr.appendChild(td);
         
                    table.getElementsByTagName("tbody")[0].appendChild(tr);
                 }
                     xmlhttp=null;
           }//if
         }  //if
     }//try
      catch(e)
       {alert(e);console.log(e);}
}//handleserverresponse 
 
</script>

<body>
 <div class="container-fluid" style="background-color:grey">
 <div class="heading"  class="heading" align=center>
	<h1>Mini Statement</h1>
 </div>
</div>
<section class="container">
   <table align="center" border=1>
<tr><td>Enter Account No. :</td>
<td><input  class="form-control" type="text" onKeyUp="search_accno()" name="accountno_to_search" id="accountno_to_search"> </td></tr>
</table>
<br><br>
<table align="center">
<tr><td>Account No. :</td> <td><input  class="form-control" type="text" value="" readonly="true" name="account_name" id="account_name"></td></tr>
<tr><td>Account Type :</td> <td><input  class="form-control" type="text" value="" readonly="true" name="account_type" id="account_type"></td></tr>
<tr><td>Balance :</td> <td><input  class="form-control" type="text" value="" readonly="true" name="balance" id="balance"></td></tr>
</table>
<br><br>

<table align="center" cellpadding="2" border="1" id="idtable" style="border-collapse:collapse">
<tbody style="background-color:white" >
<tr>
<td style="background-color:grey">Date</td>
<td style="background-color:grey">Time</td>
<td style="background-color:grey">Deposit</td>
<td style="background-color:grey">Withdraw</td>
<td style="background-color:grey">balance</td>
<td style="background-color:grey">Remark</td>
</tr>
</tbody>

</table>
</section>
<br><br><br><br><br><br><br><br><br><br>
<div class="container-fluid" style="background-color:grey">
  <div class="row px-md-n5">
   <!-- Footer -->
       <div class="copyrights">
        <div class="container">
            <div class="footer-distributed">
                <div class="footer-left">
                    <p class="footer-company-name">All Rights Reserved. &copy; 
                        <script>document.write(new Date().getFullYear());</script> 
                         Design By : 
                    <b>Suresh Pokhrail</b></p>
                </div>
            </div>
        </div><!-- end container -->
    </div><!-- end copyrights -->
    <!-- End Footer -->
  </div>
</div>
</body>
<html>