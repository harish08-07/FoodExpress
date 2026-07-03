package com.swiggy.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.swiggy.model.Food;
import com.swiggy.util.DBConnection;

public class FoodDAO {

    // Customer Menu
    public List<Food> getFoodsByRestaurant(int restaurantId) {

        List<Food> foods = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                    "SELECT f.* " +
                    "FROM foods f " +
                    "INNER JOIN restaurants r ON f.restaurant_id = r.id " +
                    "WHERE f.restaurant_id=? " +
                    "AND f.status='AVAILABLE' " +
                    "AND r.status='ACTIVE'";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, restaurantId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Food food = new Food();

                food.setId(rs.getInt("id"));
                food.setRestaurantId(rs.getInt("restaurant_id"));
                food.setName(rs.getString("name"));
                food.setPrice(rs.getDouble("price"));
                food.setCategory(rs.getString("category"));
                food.setVeg(rs.getBoolean("is_veg"));
                food.setImageUrl(rs.getString("image_url"));
                food.setStatus(rs.getString("status"));

                foods.add(food);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return foods;
    }

    // Admin - Get All Foods
    public List<Food> getAllFoods() {

        List<Food> foods = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM foods";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Food food = new Food();

                food.setId(rs.getInt("id"));
                food.setRestaurantId(rs.getInt("restaurant_id"));
                food.setName(rs.getString("name"));
                food.setPrice(rs.getDouble("price"));
                food.setCategory(rs.getString("category"));
                food.setVeg(rs.getBoolean("is_veg"));
                food.setImageUrl(rs.getString("image_url"));
                food.setStatus(rs.getString("status"));

                foods.add(food);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return foods;
    }

    // Add Food
    public boolean addFood(Food food) {

        boolean result = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO foods(restaurant_id,name,price,category,is_veg,image_url,status) VALUES(?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, food.getRestaurantId());
            ps.setString(2, food.getName());
            ps.setDouble(3, food.getPrice());
            ps.setString(4, food.getCategory());
            ps.setBoolean(5, food.isVeg());
            ps.setString(6, food.getImageUrl());
            ps.setString(7, "AVAILABLE");

            int rows = ps.executeUpdate();

            result = rows > 0;

            con.close();

        } catch (Exception e) {

            System.out.println("========== ADD FOOD ERROR ==========");
            e.printStackTrace();
            System.out.println("====================================");

        }
        return result;
    }

    // Get Food By ID
    public Food getFoodById(int id) {

        Food food = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM foods WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                food = new Food();

                food.setId(rs.getInt("id"));
                food.setRestaurantId(rs.getInt("restaurant_id"));
                food.setName(rs.getString("name"));
                food.setPrice(rs.getDouble("price"));
                food.setCategory(rs.getString("category"));
                food.setVeg(rs.getBoolean("is_veg"));
                food.setImageUrl(rs.getString("image_url"));
                food.setStatus(rs.getString("status"));
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return food;
    }

    // Update Food
    public boolean updateFood(Food food) {

        boolean result = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE foods SET restaurant_id=?,name=?,price=?,category=?,is_veg=?,image_url=? WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, food.getRestaurantId());
            ps.setString(2, food.getName());
            ps.setDouble(3, food.getPrice());
            ps.setString(4, food.getCategory());
            ps.setBoolean(5, food.isVeg());
            ps.setString(6, food.getImageUrl());
            ps.setInt(7, food.getId());

            int rows = ps.executeUpdate();

            result = rows > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    // Delete Food
    public boolean deleteFood(int id) {

        boolean result = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM foods WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            int rows = ps.executeUpdate();

            result = rows > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    // Get Food Status
    public String getFoodStatus(int id) {

        String status = "";

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT status FROM foods WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                status = rs.getString("status");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // Update Food Status
    public boolean updateFoodStatus(int id, String status) {

        boolean result = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE foods SET status=? WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, status);
            ps.setInt(2, id);

            int rows = ps.executeUpdate();

            result = rows > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }
 // Search Foods
    public List<Food> searchFoods(String keyword) {

        List<Food> foods = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql =
                    "SELECT * FROM foods " +
                    "WHERE LOWER(name) LIKE ? " +
                    "AND status='AVAILABLE'";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, "%" + keyword.toLowerCase() + "%");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Food food = new Food();

                food.setId(rs.getInt("id"));
                food.setRestaurantId(rs.getInt("restaurant_id"));
                food.setName(rs.getString("name"));
                food.setPrice(rs.getDouble("price"));
                food.setCategory(rs.getString("category"));
                food.setVeg(rs.getBoolean("is_veg"));
                food.setImageUrl(rs.getString("image_url"));
                food.setStatus(rs.getString("status"));
                food.setImageUrl(rs.getString("image_url"));

                foods.add(food);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return foods;
    }
}