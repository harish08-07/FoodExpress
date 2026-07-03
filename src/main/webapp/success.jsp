<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Order Successful</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,Helvetica,sans-serif;
}

body{

    background:#f5f5f5;

    display:flex;

    justify-content:center;

    align-items:center;

    min-height:100vh;

    padding:40px;

}

.success-card{

    width:600px;

    background:#fff;

    border-radius:20px;

    padding:40px;

    text-align:center;

    box-shadow:0 15px 40px rgba(0,0,0,.15);

    animation:pop .5s ease;

}

@keyframes pop{

    from{

        transform:scale(.8);

        opacity:0;

    }

    to{

        transform:scale(1);

        opacity:1;

    }

}

.tick{

    width:110px;

    height:110px;

    margin:auto;

    border-radius:50%;

    background:#2ecc71;

    color:#fff;

    font-size:60px;

    line-height:110px;

    font-weight:bold;

}

.success-card h1{

    margin-top:25px;

    color:#222;

    font-size:34px;

}

.success-card h3{

    margin-top:15px;

    color:#FC8019;

    font-size:22px;

}

.success-card p{

    margin-top:12px;

    color:#666;

    line-height:28px;

    font-size:16px;

}

/*=========================
      DELIVERY BOX
=========================*/

.delivery{

    margin-top:30px;

    background:#FFF3E8;

    border-radius:15px;

    padding:25px;

}

.delivery p{

    margin:0;

    color:#666;

}

.delivery h2{

    margin-top:10px;

    color:#FC8019;

    font-size:34px;

}

/*=========================
      ORDER DETAILS
=========================*/

.order-details{

    margin-top:30px;

    background:#fafafa;

    border:1px solid #eee;

    border-radius:15px;

    padding:25px;

    text-align:left;

}

.order-details h3{

    text-align:center;

    margin-bottom:20px;

    color:#333;

}

.detail-row{

    display:flex;

    justify-content:space-between;

    padding:12px 0;

    border-bottom:1px solid #ececec;

}

.detail-row:last-child{

    border-bottom:none;

}

.detail-row span{

    color:#666;

}

.detail-row strong{

    color:#222;

}

/*=========================
        BUTTONS
=========================*/

.button-group{

    margin-top:35px;

    display:flex;

    justify-content:center;

    gap:20px;

}

.btn{

    padding:14px 28px;

    border-radius:10px;

    text-decoration:none;

    color:#fff;

    background:#FC8019;

    font-weight:bold;

    transition:.3s;

}

.btn:hover{

    background:#e76f00;

}

.btn-outline{

    background:#444;

}

.btn-outline:hover{

    background:#222;

}
</style>

</head>

<body>

<div class="success-card">

    <div class="tick">
        ✓
    </div>

    <h1>
        Order Placed Successfully!
    </h1>

    <h3>
        Thank You For Choosing FoodExpress
    </h3>

    <p>
        Your order has been received and is now being prepared by the restaurant.
    </p>

    <!-- DELIVERY -->

    <div class="delivery">

        <p>Estimated Delivery</p>

        <h2>25 - 35 Minutes</h2>

    </div>

    <!-- ORDER DETAILS -->

    <div class="order-details">

        <h3>Order Details</h3>

        <div class="detail-row">
            <span>Order ID</span>
            <strong>#ORD1025</strong>
        </div>

        <div class="detail-row">
            <span>Payment</span>
            <strong>Cash On Delivery</strong>
        </div>

        <div class="detail-row">
            <span>Status</span>
            <strong style="color:#27ae60;">Preparing</strong>
        </div>

        <div class="detail-row">
            <span>Restaurant</span>
            <strong>FoodExpress Kitchen</strong>
        </div>

        <div class="detail-row">
            <span>Delivery Address</span>
            <strong>Your Saved Address</strong>
        </div>

    </div>

    <!-- BUTTONS -->

    <div class="button-group">

        <a href="restaurants" class="btn">
            Continue Shopping
        </a>

        <a href="orders" class="btn btn-outline">
            View Orders
        </a>

    </div>
    </div>

<script>

setTimeout(function(){

    window.location.href="orders";

},10000);

</script>

</body>

</html>