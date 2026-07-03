package com.swiggy.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.swiggy.model.Order;
import com.swiggy.model.OrderItem;
import com.swiggy.util.DBConnection;

public class OrderDAO {

	public boolean placeOrder(int userId, String deliveryAddress, String paymentMethod) {

	    boolean status = false;
	    Connection con = null;

	    try {

	        con = DBConnection.getConnection();
	        con.setAutoCommit(false);

	        double totalAmount = 0;

	        String cartSql =
	                "SELECT c.food_id, c.quantity, f.price " +
	                "FROM cart c " +
	                "INNER JOIN foods f ON c.food_id=f.id " +
	                "WHERE c.user_id=?";

	        PreparedStatement cartPs = con.prepareStatement(cartSql);
	        cartPs.setInt(1, userId);

	        ResultSet cartRs = cartPs.executeQuery();

	        List<int[]> cartItems = new ArrayList<>();
	        List<Double> prices = new ArrayList<>();

	        while (cartRs.next()) {

	            int foodId = cartRs.getInt("food_id");
	            int quantity = cartRs.getInt("quantity");
	            double price = cartRs.getDouble("price");

	            cartItems.add(new int[]{foodId, quantity});
	            prices.add(price);

	            totalAmount += price * quantity;
	        }

	        if (cartItems.isEmpty()) {
	            con.rollback();
	            return false;
	        }

	        String orderSql =
	                "INSERT INTO orders(user_id,total_amount,delivery_address,payment_method,status) VALUES(?,?,?,?,?)";

	        PreparedStatement orderPs =
	                con.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);

	        orderPs.setInt(1, userId);
	        orderPs.setDouble(2, totalAmount);
	        orderPs.setString(3, deliveryAddress);
	        orderPs.setString(4, paymentMethod);
	        orderPs.setString(5, "PLACED");

	        int rows = orderPs.executeUpdate();

	        if (rows > 0) {

	            ResultSet keys = orderPs.getGeneratedKeys();

	            if (keys.next()) {

	                int orderId = keys.getInt(1);

	                String itemSql =
	                        "INSERT INTO order_items(order_id,food_id,quantity,price) VALUES(?,?,?,?)";

	                PreparedStatement itemPs =
	                        con.prepareStatement(itemSql);

	                for (int i = 0; i < cartItems.size(); i++) {

	                    itemPs.setInt(1, orderId);
	                    itemPs.setInt(2, cartItems.get(i)[0]);
	                    itemPs.setInt(3, cartItems.get(i)[1]);
	                    itemPs.setDouble(4, prices.get(i));

	                    itemPs.addBatch();
	                }

	                itemPs.executeBatch();

	                PreparedStatement clearPs =
	                        con.prepareStatement("DELETE FROM cart WHERE user_id=?");

	                clearPs.setInt(1, userId);
	                clearPs.executeUpdate();

	                con.commit();

	                status = true;
	            }
	        }

	    } catch (Exception e) {

	        e.printStackTrace();

	        try {

	            if (con != null)
	                con.rollback();

	        } catch (Exception ex) {

	            ex.printStackTrace();

	        }

	    } finally {

	        try {

	            if (con != null) {

	                con.setAutoCommit(true);
	                con.close();

	            }

	        } catch (Exception e) {

	            e.printStackTrace();

	        }

	    }

	    return status;
	}
    public List<Order> getOrdersByUser(int userId) {

        List<Order> orders = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM orders WHERE user_id=? ORDER BY id DESC";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Order order = new Order();

                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("user_id"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setDeliveryAddress(rs.getString("delivery_address"));
                order.setPaymentMethod(rs.getString("payment_method"));
                order.setStatus(rs.getString("status"));
                order.setOrderDate(rs.getString("order_date"));

                orders.add(order);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orders;
    }
    public List<OrderItem> getOrderItemsByOrderId(int orderId) {

        List<OrderItem> orderItems = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT oi.id, oi.order_id, oi.food_id, oi.quantity, oi.price, f.name FROM order_items oi INNER JOIN foods f ON oi.food_id=f.id WHERE oi.order_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                OrderItem item = new OrderItem();

                item.setId(rs.getInt("id"));
                item.setOrderId(rs.getInt("order_id"));
                item.setFoodId(rs.getInt("food_id"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getDouble("price"));
                item.setFoodName(rs.getString("name"));

                orderItems.add(item);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orderItems;
    }

    public List<Order> getAllOrders() {

        List<Order> orders = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM orders ORDER BY id DESC";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Order order = new Order();

                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("user_id"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setDeliveryAddress(rs.getString("delivery_address"));
                order.setPaymentMethod(rs.getString("payment_method"));
                order.setStatus(rs.getString("status"));
                order.setOrderDate(rs.getString("order_date"));

                orders.add(order);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orders;
    }

    public Order getOrderById(int id) {

        Order order = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM orders WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                order = new Order();

                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("user_id"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setDeliveryAddress(rs.getString("delivery_address"));
                order.setPaymentMethod(rs.getString("payment_method"));
                order.setStatus(rs.getString("status"));
                order.setOrderDate(rs.getString("order_date"));
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return order;
    }

    public boolean updateOrderStatus(int id, String status) {

        boolean result = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE orders SET status=? WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, status);
            ps.setInt(2, id);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                result = true;
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }
}