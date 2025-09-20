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
    <title>Welcome to Bank/createaccount</title>  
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
<style>
.btn{
color:darkblack;
}
.btn:hover{
    color:grey;
}
</style>
<head>
<body >
 <div class="container-fluid" style="background-color:grey">
 <div class="heading"  class="heading" align=center>
	<h1>Create Account</h1>
 </div>
</div>

<section id="home" class="container" >
<form method=post action=createaccount onSubmit="return xyz()" enctype="multipart/form-data">

<table align=center><tr><td colspan=2 align=center> 

<tr><td>Select Image</td><td><input class="btn" type="file" name="account_image"><br></td><tr>
<tr><td>Name</td><td><input class="form-control" type=text maxlength=45 id=name  name=name></td></tr>

<tr><td>Phone</td><td><input class="form-control" type=text maxlength=13 id=phoneno name=phoneno ></td></tr>

<tr><td>Gender</td><td><input type=radio name=gender  id=gender_m value="M">Male
                       <input type=radio name=gender  id=gender_f value="F" >FeMale
                       <input type=radio name=gender id=gender_t  value="T">TransGender
                                                                       </td></tr>
<tr><td>Address </td><td><textarea class="form-control" rows=5 cols=10 maxlength=125 id=address name=address></textarea></td></tr>

<tr><td>Aadhar No.</td><td><input class="form-control" type=text id=ssno maxlength=16 name=ssno></td></tr> 

<tr><td>Account_type</td><td><select  id=account_type name=account_type>
                       <option  value=saving>Saving Account</option>
                       <option  value=current>Current Account</option>
                       </select>
                                                                    </td></tr>
<tr><td>Date of Birth</td><td><input class="form-control" type=date id=dob required name=dob></td></tr>
<tr><td>Email</td><td><input class="form-control" type=text id=email required name=email></td></tr>

<tr><td>Qualification</td><td><input type=checkbox  value="10th " id=qualification_10th name=qualification_10th>10th
                              <input type=checkbox value="12th "  id=qualification_12th name=qualification_12th>12th
                              <input type=checkbox  value=" graduate "  id=qualification_graduate name=qualification_graduate>Graduate
                              <input type=checkbox value=" postgraduate "  id=qualification_postgraduate name=qualification_postgraduate>Post Graduate
                              <input type=checkbox value=" Phd" id=qualification_phd name=qualification_phd>PHD
                                                                             </td></tr>

<tr><td><input type=submit class="btn btn1"></td></tr>
</table>
</form>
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
                         Design By : <b>Suresh</b></p>
                </div>
            </div>
        </div><!-- end container -->
    </div><!-- end copyrights -->
    <!-- End Footer -->
  </div>
  </div>

<script>
		function xyz()
		{

			
		try{	
			//alert("hiiii");
			var name=document.getElementById("name").value;
                         var gender_m=document.getElementById("gender_m").checked;
                          var gender_f=document.getElementById("gender_f").checked;
                         var gender_t=document.getElementById("gender_t").checked;
                        var phoneno=document.getElementById("phoneno").value;
                	var address=document.getElementById("address").value;	
		        var ssno=document.getElementById("ssno").value;
                         var email=document.getElementById("email").value;
			if(name.length==0)
			{
			alert("**Name Required***");
			return false;
			}
			if(name.length>45)
			{
			alert("***Name Length Exceeds***");
			return false;
			}
			

			for(var i=0;i<name.length;i++)
			{
			var ch=name.charAt(i);
			if((ch>='a'&&ch<='z')||(ch>='A'&&ch<='Z')||(ch==' '))
			{}			
			else
			{
				alert("***Invalid Character In Name***");			
				return false;
                        }
		
		}//for

                 if(phoneno.length==0)
			{
			alert("**phoneno Required***");
			return false;
			}
			if(phoneno.length>13)
			{
			alert("***phoneno Length Exceeds***");
			return false;
			}
                        if(phoneno.length<10)
			{
			alert("***phoneno incomplete***");
			return false;
			}
			

			for(var i=0;i<phoneno.length;i++)
			{
			var ch=phoneno.charAt(i);
			if( (ch>='0' && ch<='9') || (ch=='+') )
			{}			
			else
			{
				alert("***Invalid Character In phoneno***");			
				return false;
                        }
		}//for
   
                
                if(gender_m == false){
                     if(gender_f == false) {
                          if(gender_t == false){ 
			alert("**gender Required***");
			return false;
			}
                      }
                     }


              if(document.getElementById("qualification_10th").checked == false){
                     if(document.getElementById("qualification_12th").checked == false) {
                          if(document.getElementById("qualification_graduate").checked == false){ 
                               if(document.getElementById("qualification_postgraduate").checked== false){
                                  if(document.getElementById("qualification_phd").checked== false) {
                                     
                    			alert("**Qualification Required***");
			                 return false;
                      			
                                      }
                                   }
                                 }
                               }
                             }

               if(address.length==0)
			{
			alert("**address Required***");
			return false;
			}
			if(address.length>45)
			{
			alert("***address Length Exceeds***");
			return false;
			}
			

			for(var i=0;i<address.length;i++)
			{
			var ch=address.charAt(i);
			if((ch>='a'&&ch<='z')||(ch>='A'&&ch<='Z')||(ch==',') ||(ch=='/')||(ch==' ') || (ch>='0'&&ch<='9'))
			{}			
			else
			{
				alert("***Invalid Character In address***");			
				return false;
                        }
		
		}//for
                   if(ssno.length==0)
			{
			alert("**Aadhar Required***");
			return false;
			}
			if(ssno.length>16)
			{
			alert("***Aadhar Length Exceeds***");
			return false;
			}
                       if(ssno.length<16)
			{
			alert("***Aadhar incomplete***");
			return false;
			}
			

			for(var i=0;i<ssno.length;i++)
			{
			var ch=ssno.charAt(i);
			if(ch>='0' && ch<='9') 
			{}			
			else
			{
				alert("***Invalid Character In Aadhar***");			
				return false;
                        }
		}//for

              if(email.length==0)
			{
			alert("**email Required***");
			return false;
			}
			
                      

			for(var i=0;i<ssno.length;i++)
			{
			var ch=ssno.charAt(i);
			if((ch>='a'&&ch<='z')||(ch>='A'&&ch<='Z')||(ch>='0' && ch<='9')|| (ch=="@") || (ch==".")) 
			{}			
			else
			{
				alert("***Invalid Character In Aadhar***");			
				return false;
                        }
		}//for
                 var con=confirm("Are you Sure want to continue");
  if(con==false)
    {  
      return false;
     }
        }//try
        catch(e)
        {
          alert(e);
        }
  }//function
</script>
</body>
</html>
