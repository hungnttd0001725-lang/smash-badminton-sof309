package com.javaweb.dao;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.Banner;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class BannerDAO {
    private static final Logger LOGGER = Logger.getLogger(BannerDAO.class.getName());


    public List<Banner> getAllBanners() {
        List<Banner> list = new ArrayList<>();
        String query = "SELECT MaBanner, TieuDe, DuongDanAnh, LienKet, TrangThai FROM BANNER ORDER BY ThuTu ASC, MaBanner DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Banner b = new Banner();
                b.setId(rs.getInt("MaBanner"));
                b.setTitle(rs.getString("TieuDe"));
                b.setImageUrl(rs.getString("DuongDanAnh"));
                b.setLink(rs.getString("LienKet"));
                b.setActive(rs.getBoolean("TrangThai"));
                list.add(b);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    public List<Banner> getActiveBanners() {
        List<Banner> list = new ArrayList<>();
        String query = "SELECT MaBanner, TieuDe, DuongDanAnh, LienKet, TrangThai FROM BANNER WHERE TrangThai = 1 ORDER BY ThuTu ASC, MaBanner DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Banner b = new Banner();
                b.setId(rs.getInt("MaBanner"));
                b.setTitle(rs.getString("TieuDe"));
                b.setImageUrl(rs.getString("DuongDanAnh"));
                b.setLink(rs.getString("LienKet"));
                b.setActive(rs.getBoolean("TrangThai"));
                list.add(b);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return list;
    }

    public boolean insertBanner(Banner b) {
        String query = "INSERT INTO BANNER (TieuDe, DuongDanAnh, LienKet, TrangThai) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, b.getTitle());
            ps.setString(2, b.getImageUrl());
            ps.setString(3, b.getLink());
            ps.setBoolean(4, b.isActive());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    public boolean updateBanner(Banner b) {
        String query = "UPDATE BANNER SET TieuDe = ?, DuongDanAnh = ?, LienKet = ?, TrangThai = ? WHERE MaBanner = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, b.getTitle());
            ps.setString(2, b.getImageUrl());
            ps.setString(3, b.getLink());
            ps.setBoolean(4, b.isActive());
            ps.setInt(5, b.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }

    public boolean deleteBanner(int id) {
        String query = "DELETE FROM BANNER WHERE MaBanner = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, e.getMessage(), e);
        }
        return false;
    }
}
