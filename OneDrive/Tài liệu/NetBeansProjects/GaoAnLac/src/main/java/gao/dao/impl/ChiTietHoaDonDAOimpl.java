package gao.dao.impl;

import gao.entity.ChiTietHoaDon;
import gao.dao.ChiTietHoaDonDAO;
import gao.util.XJdbc;
import gao.util.XQuery;
import java.util.List;

public class ChiTietHoaDonDAOimpl implements ChiTietHoaDonDAO {

    private final String createSql = "INSERT INTO ChiTietHoaDon (MaHD, MaGao, DonGia, GiamGia, SoLuong) VALUES (?, ?, ?, ?, ?)";
    private final String updateSql = "UPDATE ChiTietHoaDon SET DonGia=?, GiamGia=?, SoLuong=? WHERE MaHD=? AND MaGao=?";
    private final String deleteByIdSql = "DELETE FROM ChiTietHoaDon WHERE MaCT=?";

    private final String findAllSql = """
        SELECT 
            cthd.*, 
            g.TenGao AS TenGao, 
            (cthd.SoLuong * cthd.DonGia * (1 - 
                CASE 
                    WHEN cthd.GiamGia > 1 THEN cthd.GiamGia / 100.0 
                    ELSE cthd.GiamGia 
                END
            )) AS ThanhTien 
        FROM ChiTietHoaDon cthd 
        JOIN Gao g ON g.MaGao = cthd.MaGao
    """;

    private final String findByIdSql = findAllSql + " WHERE cthd.MaCT=?";
    private final String findLastSql = findAllSql + " WHERE cthd.MaCT = (SELECT MAX(MaCT) FROM ChiTietHoaDon)";
    private final String findByHoaDonIdSql = findAllSql + " WHERE cthd.MaHD=?";
    private final String findByGaoIdSql = findAllSql + " WHERE cthd.MaGao=?";

    @Override
    public ChiTietHoaDon create(ChiTietHoaDon entity) {
        Object[] values = {
            entity.getMaHD(),
            entity.getMaGao(),
            entity.getDonGia(),
            entity.getGiamGia(),
            entity.getSoLuong()
        };
        XJdbc.executeUpdate(createSql, values);
        return XQuery.getSingleBean(ChiTietHoaDon.class, findLastSql);
    }

    @Override
    public void update(ChiTietHoaDon entity) {
        Object[] values = {
            entity.getDonGia(),
            entity.getGiamGia(),
            entity.getSoLuong(),
            entity.getMaHD(),
            entity.getMaGao()
        };
        XJdbc.executeUpdate(updateSql, values);
    }

    @Override
    public void deleteById(Long maCT) {
        XJdbc.executeUpdate(deleteByIdSql, maCT);
    }

    @Override
    public List<ChiTietHoaDon> findAll() {
        return XQuery.getBeanList(ChiTietHoaDon.class, findAllSql);
    }

    @Override
    public ChiTietHoaDon findById(Long id) {
        return XQuery.getSingleBean(ChiTietHoaDon.class, findByIdSql, id);
    }

    @Override
    public List<ChiTietHoaDon> findByHoaDonId(Long maHD) {
        return XQuery.getBeanList(ChiTietHoaDon.class, findByHoaDonIdSql, maHD);
    }

    @Override
    public List<ChiTietHoaDon> findByGaoId(String maGao) {
        return XQuery.getBeanList(ChiTietHoaDon.class, findByGaoIdSql, maGao);
    }

    @Override
    public ChiTietHoaDon findByUsername(Long username) {
        throw new UnsupportedOperationException("ChiTietHoaDon khong co Username.");
    }
}
