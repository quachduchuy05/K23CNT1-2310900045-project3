package com.qdh._5.CNT1.QDH.Controller;

import com.qdh._5.CNT1.QDH.Entity.Booking;
import com.qdh._5.CNT1.QDH.Repository.BookingRepository;
import com.qdh._5.CNT1.QDH.Repository.CarRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;

@Controller
@RequestMapping("/booking")
public class BookingController {

    private final BookingRepository bookingRepo;
    private final CarRepository carRepo;

    public BookingController(BookingRepository bookingRepo, CarRepository carRepo) {
        this.bookingRepo = bookingRepo;
        this.carRepo = carRepo;
    }

    // =============================
    // FORM ĐẶT LỊCH THEO XE
    // =============================
    @GetMapping("/add/{carId}")
    public String add(@PathVariable Integer carId, Model model) {
        Booking booking = new Booking();
        booking.setCar(carRepo.findById(carId).orElse(null));
        model.addAttribute("booking", booking);
        return "booking-form";
    }

    // =============================
    // LƯU LỊCH + CHUYỂN TRANG THÀNH CÔNG
    // =============================
    @PostMapping("/save")
    public String save(
            @RequestParam Integer carId,
            @RequestParam String customerName,
            @RequestParam String phone,
            @RequestParam String bookingDate
    ) {
        Booking booking = new Booking();
        booking.setCustomerName(customerName);
        booking.setPhone(phone);
        booking.setBookingDate(LocalDate.parse(bookingDate));
        booking.setCar(carRepo.findById(carId).orElse(null));

        bookingRepo.save(booking);

        // 👉 SAU KHI ĐẶT XONG → TRANG THÀNH CÔNG
        return "redirect:/booking/success";
    }

    // =============================
    // TRANG ĐẶT LỊCH THÀNH CÔNG
    // =============================
    @GetMapping("/success")
    public String success() {
        return "booking-success";
    }
}
