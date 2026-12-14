package com.javaweb.dao;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.TinTuc;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TinTucDAO {
    private static final Logger LOGGER = Logger.getLogger(TinTucDAO.class.getName());

    
    public List<TinTuc> getAllTinTuc() {
        List<TinTuc> list = new ArrayList<>();
        String sql = "SELECT t.*, n.HoTen AS TenTacGia FROM TIN_TUC t LEFT JOIN NGUOI_DUNG n ON t.TacGia = n.MaNguoiDung ORDER BY t.NgayDang DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                TinTuc t = new TinTuc();
                t.setMaTinTuc(rs.getInt("MaTinTuc"));
                t.setTieuDe(rs.getString("TieuDe"));
                t.setNoiDung(rs.getString("NoiDung"));
                t.setHinhAnh(rs.getString("HinhAnh"));
                t.setTacGia(rs.getInt("TacGia"));
                t.setTenTacGia(rs.getString("TenTacGia"));
                t.setLuotXem(rs.getInt("LuotXem"));
                t.setTrangThai(rs.getBoolean("TrangThai"));
                t.setNgayDang(rs.getTimestamp("NgayDang"));
                list.add(t);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi getAllTinTuc: ", e);
        }
        return list;
    }

    public TinTuc getTinTucById(int id) {
        String sql = "SELECT t.*, n.HoTen AS TenTacGia FROM TIN_TUC t LEFT JOIN NGUOI_DUNG n ON t.TacGia = n.MaNguoiDung WHERE t.MaTinTuc = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    TinTuc t = new TinTuc();
                    t.setMaTinTuc(rs.getInt("MaTinTuc"));
                    t.setTieuDe(rs.getString("TieuDe"));
                    t.setNoiDung(rs.getString("NoiDung"));
                    t.setHinhAnh(rs.getString("HinhAnh"));
                    t.setTacGia(rs.getInt("TacGia"));
                    t.setTenTacGia(rs.getString("TenTacGia"));
                    t.setLuotXem(rs.getInt("LuotXem"));
                    t.setTrangThai(rs.getBoolean("TrangThai"));
                    t.setNgayDang(rs.getTimestamp("NgayDang"));
                    return t;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi getTinTucById: ", e);
        }
        return null;
    }

    public void incrementLuotXem(int id) {
        String sql = "UPDATE TIN_TUC SET LuotXem = ISNULL(LuotXem, 0) + 1 WHERE MaTinTuc = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            LOGGER.log(Level.WARNING, "Lỗi incrementLuotXem: ", e);
        }
    }

    public boolean insertTinTuc(TinTuc t) {
        String sql = "INSERT INTO TIN_TUC (TieuDe, NoiDung, HinhAnh, TacGia, TrangThai) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getTieuDe());
            ps.setString(2, t.getNoiDung());
            ps.setString(3, t.getHinhAnh());
            ps.setInt(4, t.getTacGia());
            ps.setBoolean(5, t.isTrangThai());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi insertTinTuc: ", e);
        }
        return false;
    }

    public boolean updateTinTuc(TinTuc t) {
        String sql = "UPDATE TIN_TUC SET TieuDe=?, NoiDung=?, HinhAnh=?, TacGia=?, TrangThai=? WHERE MaTinTuc=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getTieuDe());
            ps.setString(2, t.getNoiDung());
            ps.setString(3, t.getHinhAnh());
            ps.setInt(4, t.getTacGia());
            ps.setBoolean(5, t.isTrangThai());
            ps.setInt(6, t.getMaTinTuc());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi updateTinTuc: ", e);
        }
        return false;
    }

    public boolean deleteTinTuc(int id) {
        String sql = "DELETE FROM TIN_TUC WHERE MaTinTuc=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi deleteTinTuc: ", e);
        }
        return false;
    }
}
