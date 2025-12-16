package com.qdh._5.CNT1.QDH.Repository;

import com.qdh._5.CNT1.QDH.Entity.Admin;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AdminRepository extends JpaRepository<Admin, Integer> {

    Admin findByUsername(String username);

}
