package com.qdh._5.CNT1.QDH.Repository;

import com.qdh._5.CNT1.QDH.Entity.Car;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface CarRepository extends JpaRepository<Car, Integer> {
    List<Car> findByBrand_Id(Integer brandId);
}
