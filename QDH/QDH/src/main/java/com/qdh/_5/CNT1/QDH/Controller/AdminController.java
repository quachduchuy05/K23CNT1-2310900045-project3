package com.qdh._5.CNT1.QDH.Controller;

import com.qdh._5.CNT1.QDH.Repository.BookingRepository;
import com.qdh._5.CNT1.QDH.Repository.CarRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private final CarRepository carRepo;
    private final BookingRepository bookingRepo;

    public AdminController(CarRepository carRepo, BookingRepository bookingRepo) {
        this.carRepo = carRepo;
        this.bookingRepo = bookingRepo;
    }

    // ✅ ADMIN DUY NHẤT
    @GetMapping
    public String admin(Model model) {
        model.addAttribute("cars", carRepo.findAll());
        model.addAttribute("bookings", bookingRepo.findAll());
        return "admin";
    }

    // ====== XOÁ XE ======
    @GetMapping("/car/delete/{id}")
    public String deleteCar(@PathVariable Integer id) {
        carRepo.deleteById(id);
        return "redirect:/admin";
    }

    // ====== XOÁ BOOKING ======
    @GetMapping("/booking/delete/{id}")
    public String deleteBooking(@PathVariable Integer id) {
        bookingRepo.deleteById(id);
        return "redirect:/admin";
    }
}
