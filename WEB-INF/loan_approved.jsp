<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%
     Connection con=null;
     Statement st=null;
     ResultSet rt=null;
  String name[]=null, account_type[]=null,remark[]=null,date[]=null,time[]=null;
  int accno[]=null;
  int l_accno[]=null,sno[]=null,loan_type[]=null,loan_amount[]=null,loan_duration[]=null,status[]=null;
  try{
    Class.forName("com.mysql.jdbc.Driver");
    con=DriverManager.getConnection("jdbc:mysql://localhost:3306/bank","root","root");
    st=con.createStatement();
    
       
    String user= request.getParameter("user");    
     int count=0;

    rt=st.executeQuery("select sno,date_format(date,'%d-%m-%Y') as date ,time,accno,loan_amount,loan_type,loan_duration,remark,status from loan_apply where status=0");
     count=0;
     while(rt.next())
     {
        count++;
     }
    
    l_accno = new int[count];
    name= new String[count];
    remark = new String[count];
    date= new String[count];
    time = new String[count];
     loan_type=new int[count];
     loan_amount=new int[count];
     loan_duration=new int[count];
     status=new int[count];
     sno=new int[count];
     name=new String[count];
     account_type = new String[count];
     count=0;

     rt.beforeFirst();
     while(rt.next())
     {
        l_accno[count]=rt.getInt("accno");
        remark[count]=rt.getString("remark");
        date[count]=rt.getString("date");
        time[count]=rt.getString("time");

         sno[count]=rt.getInt("sno");
         loan_type[count]=rt.getInt("loan_type");
         loan_amount[count]=rt.getInt("loan_amount");
         loan_duration[count]=rt.getInt("loan_duration");
         status[count]=rt.getInt("status");
         remark[count]=rt.getString("remark");
     }
rt.close();
     rt=st.executeQuery("select accno,name,account_type from account ");
    while(rt.next())
    {   
        for(int loop=0;loop<l_accno.length;loop++)
        { 
            if(rt.getInt("accno") == l_accno[loop])
            {
                name[loop] = rt.getString("name");
                account_type[loop]= rt.getString("account_type");
            }
        }
    count++;
    }
    rt.close();

 }catch(Exception e){ System.out.println(e); }
   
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
    <title>Loan Approved/Reject</title>  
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
	<h1>Loan Approved</h1>
 </div>
</div>
<section class="container-fluid">
<br><br>
<table class="table-hover" border="1" align="center" cellpadding="4" cellspacing="4" id="idtable">
<tr align="center" valign="top">

<td style="background-color:yellow" >S.no.</td>
<td style="background-color:yellow" >Date</td>
<td style="background-color:yellow" >Time</td>

<td style="background-color:yellow" >Accno</td>
<td style="background-color:yellow">Name</td>
<td style="background-color:yellow">Account type</td>
<td style="background-color:yellow">Loan Amount</td>
<td style="background-color:yellow">Loan Type</td>
<td  style="background-color:yellow">Loan Duration</td>
<td style="background-color:yellow">Status</td>
<td style="background-color:yellow">Remark</td>
<td style="background-color:yellow">Approve/Reject</td>
</tr>

<%
    for(int loop=0;loop<l_accno.length;loop++)
    {
     %>
     <tr> 
     <td style="background-color:white"><%=loop+1%></td>
     <td style="background-color:white"><%=date[loop]+1%></td>
     <td style="background-color:white"><%=time[loop]%></td>
     <td style="background-color:white"><%=l_accno[loop]%></td>
         
    <td style="background-color:white"> <%=name[loop]%> </td> 
    <td style="background-color:white"> <%=account_type[loop]%> </td> 
<!--  remark,status-->
     <td style="background-color:white"> <%=loan_amount[loop]%> </td>     

     <% String temp="" ;
        if(loan_type[loop]==1)   
        temp="Business Launching";

        if(loan_type[loop]==2)   
        temp="Home Improvement";

        if(loan_type[loop]==3)   
        temp="House Buying";

        if(loan_type[loop]==4)   
        temp="Investments";

        if(loan_type[loop]==5)   
        temp="Education";

        if(loan_type[loop]==6)   
        temp="Others";
    %>
     <td style="background-color:white"> <%=temp%>  </td> 

     <td style="background-color:white"> <%=loan_duration[loop]%> Month </td> 
      <% 
        temp="" ;
        if(status[loop]==0)   
        temp="Pending";
    %>  
     <td style="background-color:white"> Pending</td>
     <td style="background-color:white"> <%=remark[loop]%></td>
      <td style="background-color:white"><button type="button" onclick="approved_ajax(<%=loop+1%>,<%=sno[loop]%>)" id="approved_button" id="approved_button">Approved</button>
        <button type="button" onclick="reject_ajax(<%=loop+1%>,<%=sno[loop]%>)" id="reject_button" id="reject_button">Reject</button>
      </td>
     </tr>
     <%
     }//while
  %>
</table>
</section>

<div class="container-fluid" style="background-color:grey;margin-top:450px;">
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
  <script>
    var row_index=0;
    function approved_ajax(row_no,sno)
    {
        try
        {
        
       row_index = row_no;
        var url="loan_approved?sno="+sno;
        url = url + "&status="+1;
       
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
    }

    function reject_ajax(row_no,sno)
    {
        try
        {
         row_index = row_no;
         var url="loan_approved?sno="+sno;
         url = url + "&status="+2;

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

    }
      
function handleServerRespose_loan()
{
 try
    {
     if(xmlhttp.readyState==4)
        {
          if(xmlhttp.status==200)
             {
               var table = document.getElementById("idtable");
               if(xmlhttp.responseText==1)
               {
                    table.rows[row_index].cells[9].innerHTML = "Approved";
               }
                if(xmlhttp.responseText==2)
               {
                    table.rows[row_index].cells[9].innerHTML = "Rejected";
               }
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