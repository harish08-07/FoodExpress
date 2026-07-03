package com.swiggy.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.swiggy.model.Cart;
import com.swiggy.util.DBConnection;

public class CartDAO {

    public boolean addToCart(int userId, int foodId) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String checkSql =
                    "SELECT * FROM cart WHERE user_id=? AND food_id=?";

            PreparedStatement checkPs =
                    con.prepareStatement(checkSql);

            checkPs.setInt(1, userId);
            checkPs.setInt(2, foodId);

            ResultSet rs = checkPs.executeQuery();

            if(rs.next()){

                String updateSql =
                        "UPDATE cart SET quantity=quantity+1 WHERE user_id=? AND food_id=?";

                PreparedStatement ps =
                        con.prepareStatement(updateSql);

                ps.setInt(1, userId);
                ps.setInt(2, foodId);

                status = ps.executeUpdate()>0;

            }else{

                String insertSql =
                        "INSERT INTO cart(user_id,food_id,quantity) VALUES(?,?,1)";

                PreparedStatement ps =
                        con.prepareStatement(insertSql);

                ps.setInt(1,userId);
                ps.setInt(2,foodId);

                status = ps.executeUpdate()>0;

            }

            con.close();

        }catch(Exception e){
            e.printStackTrace();
        }

        return status;
    }

    public List<Cart> getCartItems(int userId){

        List<Cart> list=new ArrayList<>();

        try{

            Connection con=DBConnection.getConnection();

            String sql=
            "SELECT c.id,c.user_id,c.food_id,c.quantity,"+
            "f.name,f.price,f.image_url "+
            "FROM cart c "+
            "JOIN foods f ON c.food_id=f.id "+
            "WHERE c.user_id=?";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setInt(1,userId);

            ResultSet rs=ps.executeQuery();

            while(rs.next()){

                Cart cart=new Cart();

                cart.setId(rs.getInt("id"));
                cart.setUserId(rs.getInt("user_id"));
                cart.setFoodId(rs.getInt("food_id"));
                cart.setQuantity(rs.getInt("quantity"));
                cart.setFoodName(rs.getString("name"));
                cart.setPrice(rs.getDouble("price"));
                cart.setImageUrl(rs.getString("image_url"));

                list.add(cart);

            }

            con.close();

        }catch(Exception e){
            e.printStackTrace();
        }

        return list;
    }

    // REMOVE ITEM

    public boolean removeCartItem(int cartId,int userId){

        boolean status=false;

        try{

            Connection con=DBConnection.getConnection();

            String sql=
            "DELETE FROM cart WHERE id=? AND user_id=?";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setInt(1,cartId);
            ps.setInt(2,userId);

            status=ps.executeUpdate()>0;

            con.close();

        }catch(Exception e){
            e.printStackTrace();
        }

        return status;

    }

    // ==========================
    // INCREASE QUANTITY
    // ==========================

    public void increaseQuantity(int cartId){

        try{

            Connection con=DBConnection.getConnection();

            String sql=
            "UPDATE cart SET quantity=quantity+1 WHERE id=?";

            PreparedStatement ps=con.prepareStatement(sql);

            ps.setInt(1,cartId);

            ps.executeUpdate();

            con.close();

        }catch(Exception e){
            e.printStackTrace();
        }

    }

    // ==========================
    // DECREASE QUANTITY
    // ==========================

    public void decreaseQuantity(int cartId){

        try{

            Connection con=DBConnection.getConnection();

            String check=
            "SELECT quantity FROM cart WHERE id=?";

            PreparedStatement cps=
            con.prepareStatement(check);

            cps.setInt(1,cartId);

            ResultSet rs=cps.executeQuery();

            if(rs.next()){

                int qty=rs.getInt("quantity");

                if(qty>1){

                    String sql=
                    "UPDATE cart SET quantity=quantity-1 WHERE id=?";

                    PreparedStatement ps=
                    con.prepareStatement(sql);

                    ps.setInt(1,cartId);

                    ps.executeUpdate();

                }else{

                    String sql=
                    "DELETE FROM cart WHERE id=?";

                    PreparedStatement ps=
                    con.prepareStatement(sql);

                    ps.setInt(1,cartId);

                    ps.executeUpdate();

                }

            }

            con.close();

        }catch(Exception e){
            e.printStackTrace();
        }

    }

}