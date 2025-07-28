package gao.entity;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@NoArgsConstructor
@AllArgsConstructor
@Builder
@Data
public class ChiTietHoaDon {
    private int maCT;
    private int maHD;    
    private int maGao;     
    private double donGia;  
    private double giamGia; 
    private int soLuong;   
    private double thanhTien;
    private String TenGao;
}
