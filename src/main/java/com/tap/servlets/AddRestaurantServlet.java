package com.tap.servlets;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.Base64;

import org.json.JSONObject;

import com.tap.DAOImplementation.RestaurantDAOImpl;
import com.tap.Model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/AddRestaurantServlet")
@MultipartConfig
public class AddRestaurantServlet extends HttpServlet {

    private static final String API_KEY =
            "674c8daeff4744ff1e596b152145d6a0";

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        Restaurant restaurant = new Restaurant();

        restaurant.setName(req.getParameter("name"));
        restaurant.setCuisineType(req.getParameter("cuisine"));
        restaurant.setDeliveryTime(
                Integer.parseInt(req.getParameter("deliveryTime")));
        restaurant.setAddress(req.getParameter("address"));
        restaurant.setRating(
                Double.parseDouble(req.getParameter("rating")));

        // Image Part
        Part part = req.getPart("imagePath");

        InputStream is = part.getInputStream();

        byte[] bytes = is.readAllBytes();

        String base64 =
                Base64.getEncoder().encodeToString(bytes);

        String apiUrl =
                "https://api.imgbb.com/1/upload?key=" + API_KEY;

        HttpURLConnection con =
                (HttpURLConnection) new URL(apiUrl).openConnection();

        con.setRequestMethod("POST");
        con.setDoOutput(true);

        String postData =
                "image=" + URLEncoder.encode(base64, "UTF-8");

        OutputStream os = con.getOutputStream();
        os.write(postData.getBytes());
        os.flush();
        os.close();

        BufferedReader br =
                new BufferedReader(
                        new InputStreamReader(con.getInputStream()));

        String line;
        StringBuilder sb = new StringBuilder();

        while ((line = br.readLine()) != null) {
            sb.append(line);
        }

        br.close();

        JSONObject json = new JSONObject(sb.toString());

        String imageUrl =
                json.getJSONObject("data").getString("url");


        restaurant.setImagePath(imageUrl);

        RestaurantDAOImpl dao = new RestaurantDAOImpl();

        dao.addRestaurant(restaurant);

        resp.sendRedirect("RestaurantManagement");
    }
}