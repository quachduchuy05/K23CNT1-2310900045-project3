package com.qdh._5.CNT1.QDH.Controller;

import com.qdh._5.CNT1.QDH.Repository.CarRepository;
import com.qdh._5.CNT1.QDH.Repository.CarBrandRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/cars")
public class CarController {

    private final CarRepository carRepo;
    private final CarBrandRepository brandRepo;

    public CarController(CarRepository carRepo, CarBrandRepository brandRepo) {
        this.carRepo = carRepo;
        this.brandRepo = brandRepo;
    }

    // ===== DANH SÁCH XE =====
    @GetMapping
    public String list(Model model) {
        model.addAttribute("cars", carRepo.findAll());
        model.addAttribute("brands", brandRepo.findAll());
        return "cars";
    }

    // ===== XE THEO HÃNG (THEO ID) =====
    @GetMapping("/brand/{brandId}")
    public String byBrand(@PathVariable Integer brandId, Model model) {
        model.addAttribute("cars", carRepo.findByBrand_Id(brandId));
        model.addAttribute("brands", brandRepo.findAll());
        return "cars";
    }

    // ===== CHI TIẾT XE =====
    @GetMapping("/{id}")
    public String detail(@PathVariable Integer id, Model model) {
        model.addAttribute("car", carRepo.findById(id).orElse(null));
        return "car-detail";
    }
}
