<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>



<%@page import="java.util.List"%>
<%@page import="com.tap.Model.Order"%>

<%
List<Order> orders = (List<Order>)request.getAttribute("Orders");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Order History</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial,Helvetica,sans-serif;
}

body{

background:#111827;
color:white;
padding:40px;
animation:fadeBody .8s;

}

@keyframes fadeBody{

from{
opacity:0;
transform:translateY(20px);
}

to{
opacity:1;
transform:translateY(0);
}

}

.container{

width:95%;
margin:auto;

}

h1{

text-align:center;
margin-bottom:30px;
font-size:38px;
color:#00d9ff;

}

table{

width:100%;
border-collapse:collapse;
background:#1f2937;
border-radius:15px;
overflow:hidden;
box-shadow:0 15px 40px rgba(0,0,0,.5);

}

th{

background:#00bcd4;
color:white;
padding:18px;
font-size:18px;

}

td{

padding:18px;
text-align:center;
border-bottom:1px solid #333;

}

tr{

transition:.35s;

}

tr:hover{

background:#374151;
transform:scale(1.01);

}

.status{

padding:8px 15px;
border-radius:30px;
font-weight:bold;

}

.delivered{

background:#16a34a;

}

.pending{

background:#f59e0b;

}

.cancelled{

background:#ef4444;

}

.home{

display:inline-block;
margin-top:35px;
padding:15px 35px;
background:#00bcd4;
color:white;
text-decoration:none;
border-radius:40px;
font-size:18px;
transition:.3s;
box-shadow:0 10px 25px rgba(0,188,212,.4);

}

.home:hover{

transform:translateY(-5px);
background:#06d5f5;

}

.empty{

text-align:center;
font-size:22px;
padding:60px;
background:#1f2937;
border-radius:15px;

}

</style>

</head>

<body>

<div class="container">

<h1>📦 My Order History</h1>

<%
if(orders==null || orders.isEmpty()){
%>

<div class="empty">

No Orders Found

</div>

<%
}
else{
%>

<table>

<tr>

<th>Order ID</th>
<th>Restaurant</th>
<th>Amount</th>
<th>Status</th>
<th>Payment</th>
<th>Date</th>

</tr>

<%

for(Order o: orders){

String css="pending";

if("Delivered".equalsIgnoreCase(o.getStatus()))
css="delivered";

else if("Cancelled".equalsIgnoreCase(o.getStatus()))
css="cancelled";

%>

<tr>

<td><%=o.getOrderId()%></td>

<td><%=o.getRestaurantName()%></td>

<td>₹<%=o.getTotalAmount()%></td>

<td>

<span class="status <%=css%>">

<%=o.getStatus()%>

</span>

</td>

<td><%=o.getPaymentMethod()%></td>

<td><%=o.getOrderDate()%></td>

</tr>

<%

}

%>

</table>

<%

}

%>

<div style="text-align:center">

<a href="Home" class="home">
🏠 Back To Home
</a>

</div>

</div>

</body>
</html>