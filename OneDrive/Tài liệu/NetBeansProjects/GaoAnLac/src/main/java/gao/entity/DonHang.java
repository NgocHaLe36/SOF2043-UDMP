/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package gao.entity;

import java.sql.Date;
import java.sql.Timestamp;
import java.time.LocalDate;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 *
 * @author lengh
 */
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Data
public class DonHang {

    private int maDH;
    private String tenKH;
    private String sdt;
    private String diaChi;
    private Date ngayDat;
    private int maGao;
    private String soLuong;
    private String trangThai;
}
