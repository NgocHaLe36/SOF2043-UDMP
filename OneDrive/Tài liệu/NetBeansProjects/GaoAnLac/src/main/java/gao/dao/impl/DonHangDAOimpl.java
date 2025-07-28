package gao.dao.impl;

import gao.entity.DonHang;
import gao.dao.DonHangDAO;
import gao.util.XJdbc;
import gao.util.XQuery;
import java.util.List;

public class DonHangDAOimpl implements DonHangDAO {

    private final String createSql = "INSERT INTO DonHang (MaDH,TenKH, SDT, DiaChi, NgayDat, MaGao, SoLuong, TrangThai) VALUES (?,?, ?, ?, ?, ?, ?, ?)";
    private final String updateSql = "UPDATE DonHang SET TenKH=?, SDT=?, DiaChi=?, NgayDat=?, MaGao=?, SoLuong=?, TrangThai=? WHERE MaDH=?";
    private final String deleteByIdSql = "DELETE FROM DonHang WHERE MaDH=?";
    private final String findAllSql = "SELECT MaDH, TenKH, SDT, DiaChi, NgayDat, MaGao, SoLuong, TrangThai FROM DonHang";
    private final String findByIdSql = findAllSql + " WHERE MaDH=?";

    @Override
    public DonHang create(DonHang entity) {
        Object[] values = {
            entity.getMaDH(),
            entity.getTenKH(),
            entity.getSdt(),
            entity.getDiaChi(),
            entity.getNgayDat(),
            entity.getMaGao(),
            entity.getSoLuong(),
            entity.getTrangThai()
        };
        XJdbc.executeUpdate(createSql, values);
        return entity;
    }

    @Override
    public void update(DonHang entity) {
        Object[] values = {
            entity.getTenKH(),
            entity.getSdt(),
            entity.getDiaChi(),
            entity.getNgayDat(),
            entity.getMaGao(),
            entity.getSoLuong(),
            entity.getTrangThai(),
            entity.getMaDH()
        };
        XJdbc.executeUpdate(updateSql, values);
    }

    @Override
    public void deleteById(String id) {
        XJdbc.executeUpdate(deleteByIdSql, id);
    }

    @Override
    public List<DonHang> findAll() {
        return XQuery.getBeanList(DonHang.class, findAllSql);
    }

    @Override
    public DonHang findById(String id) {
        return XQuery.getSingleBean(DonHang.class, findByIdSql, id);
    }

    @Override
    public DonHang findByUsername(String username) {
        return null; // Không dùng cho đơn hàng
    }
}
