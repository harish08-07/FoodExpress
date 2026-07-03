package com.swiggy.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.swiggy.model.Restaurant;
import com.swiggy.util.DBConnection;

public class RestaurantDAO {

    // Get all restaurants
    public List<Restaurant> getAllRestaurants() {

        List<Restaurant> restaurants = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM restaurants WHERE status='ACTIVE'";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Restaurant restaurant = new Restaurant();

                restaurant.setId(rs.getInt("id"));
                restaurant.setName(rs.getString("name"));
                restaurant.setLocation(rs.getString("location"));
                restaurant.setCuisine(rs.getString("cuisine"));
                restaurant.setRating(rs.getDouble("rating"));
                restaurant.setImageUrl(rs.getString("image_url"));

                restaurants.add(restaurant);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return restaurants;
    }

    // Add Restaurant
    public boolean addRestaurant(Restaurant restaurant) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO restaurants(name,location,cuisine,rating,image_url,status)\r\n"
            		+ "VALUES(?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getLocation());
            ps.setString(3, restaurant.getCuisine());
            ps.setDouble(4, restaurant.getRating());
            ps.setString(5, restaurant.getImageUrl());
            ps.setString(6, "ACTIVE");

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    
 // Delete Restaurant
 // Soft Delete Restaurant
    public boolean deleteRestaurant(int id) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE restaurants SET status='INACTIVE' WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            int rows = ps.executeUpdate();

            status = rows > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    // Get Restaurant By ID
    public Restaurant getRestaurantById(int id) {

        Restaurant restaurant = null;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM restaurants WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                restaurant = new Restaurant();

                restaurant.setId(rs.getInt("id"));
                restaurant.setName(rs.getString("name"));
                restaurant.setLocation(rs.getString("location"));
                restaurant.setCuisine(rs.getString("cuisine"));
                restaurant.setRating(rs.getDouble("rating"));
                restaurant.setImageUrl(rs.getString("image_url"));
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return restaurant;
    }

    // Update Restaurant
    public boolean updateRestaurant(Restaurant restaurant) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE restaurants SET name=?, location=?, cuisine=?, rating=?, image_url=? WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getLocation());
            ps.setString(3, restaurant.getCuisine());
            ps.setDouble(4, restaurant.getRating());
            ps.setString(5, restaurant.getImageUrl());
            ps.setInt(6, restaurant.getId());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}