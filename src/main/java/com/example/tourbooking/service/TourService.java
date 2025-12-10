package com.example.tourbooking.service;

import com.example.tourbooking.model.Tour;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class TourService {

    private final List<Tour> tours = new ArrayList<>();

    public TourService() {
        seedData();
    }

    private void seedData() {
        Tour tour1 = new Tour();
        tour1.setName("Tour Đà Nẵng 3N2Đ");
        tour1.setImageUrl("https://picsum.photos/seed/danang/800/400");
        tour1.setPrice(new BigDecimal("3500000"));
        tour1.setDiscount(new BigDecimal("15")); // Giảm 15%
        tour1.setLocation("Đà Nẵng");
        tour1.setDays(3);
        tour1.setStartDate(LocalDate.now().plusDays(7));
        tour1.setMaxGuests(20);
        tour1.setDescription("Khám phá thành phố biển Đà Nẵng, Bà Nà Hills và Hội An cổ kính.");
        tours.add(tour1);

        Tour tour2 = new Tour();
        tour2.setName("Tour Phú Quốc 4N3Đ");
        tour2.setImageUrl("https://picsum.photos/seed/phuquoc/800/400");
        tour2.setPrice(new BigDecimal("5500000"));
        tour2.setLocation("Phú Quốc");
        tour2.setDays(4);
        tour2.setStartDate(LocalDate.now().plusDays(14));
        tour2.setMaxGuests(25);
        tour2.setDescription("Nghỉ dưỡng cao cấp tại Đảo Ngọc Phú Quốc, tham quan Vinwonders & Safari.");
        tours.add(tour2);

        Tour tour3 = new Tour();
        tour3.setName("Tour Hà Nội - Sapa 4N3Đ");
        tour3.setImageUrl("https://picsum.photos/seed/sapa/800/400");
        tour3.setPrice(new BigDecimal("4200000"));
        tour3.setLocation("Sapa");
        tour3.setDays(4);
        tour3.setStartDate(LocalDate.now().plusDays(10));
        tour3.setMaxGuests(18);
        tour3.setDescription("Trải nghiệm văn hóa vùng cao, tham quan Fansipan và các bản làng dân tộc.");
        tours.add(tour3);

        Tour tour4 = new Tour();
        tour4.setName("Tour Hạ Long Bay 2N1Đ");
        tour4.setImageUrl("https://picsum.photos/seed/halong/800/400");
        tour4.setPrice(new BigDecimal("2800000"));
        tour4.setDiscount(new BigDecimal("20")); // Giảm 20%
        tour4.setLocation("Hạ Long");
        tour4.setDays(2);
        tour4.setStartDate(LocalDate.now().plusDays(5));
        tour4.setMaxGuests(30);
        tour4.setDescription("Du thuyền trên vịnh Hạ Long, tham quan hang động và tắm biển.");
        tours.add(tour4);

        Tour tour5 = new Tour();
        tour5.setName("Tour Nha Trang 3N2Đ");
        tour5.setImageUrl("https://picsum.photos/seed/nhatrang/800/400");
        tour5.setPrice(new BigDecimal("3800000"));
        tour5.setLocation("Nha Trang");
        tour5.setDays(3);
        tour5.setStartDate(LocalDate.now().plusDays(12));
        tour5.setMaxGuests(22);
        tour5.setDescription("Thành phố biển xinh đẹp với bãi biển dài, Vinpearl Land và các đảo xung quanh.");
        tours.add(tour5);

        Tour tour6 = new Tour();
        tour6.setName("Tour Huế - Đà Nẵng - Hội An 5N4Đ");
        tour6.setImageUrl("https://picsum.photos/seed/hue/800/400");
        tour6.setPrice(new BigDecimal("4800000"));
        tour6.setLocation("Huế");
        tour6.setDays(5);
        tour6.setStartDate(LocalDate.now().plusDays(15));
        tour6.setMaxGuests(20);
        tour6.setDescription("Hành trình khám phá di sản văn hóa: Cố đô Huế, Đà Nẵng và phố cổ Hội An.");
        tours.add(tour6);

        Tour tour7 = new Tour();
        tour7.setName("Tour Đà Lạt 3N2Đ");
        tour7.setImageUrl("https://picsum.photos/seed/dalat/800/400");
        tour7.setPrice(new BigDecimal("3200000"));
        tour7.setDiscount(new BigDecimal("25")); // Giảm 25%
        tour7.setLocation("Đà Lạt");
        tour7.setDays(3);
        tour7.setStartDate(LocalDate.now().plusDays(8));
        tour7.setMaxGuests(25);
        tour7.setDescription("Thành phố ngàn hoa với khí hậu mát mẻ, tham quan thác nước và vườn hoa.");
        tours.add(tour7);

        Tour tour8 = new Tour();
        tour8.setName("Tour Mũi Né - Phan Thiết 2N1Đ");
        tour8.setImageUrl("https://picsum.photos/seed/muine/800/400");
        tour8.setPrice(new BigDecimal("2500000"));
        tour8.setLocation("Mũi Né");
        tour8.setDays(2);
        tour8.setStartDate(LocalDate.now().plusDays(6));
        tour8.setMaxGuests(28);
        tour8.setDescription("Tham quan đồi cát bay, suối Hồng và tắm biển tại Mũi Né.");
        tours.add(tour8);

        Tour tour9 = new Tour();
        tour9.setName("Tour Cần Thơ - Châu Đốc 3N2Đ");
        tour9.setImageUrl("https://picsum.photos/seed/cantho/800/400");
        tour9.setPrice(new BigDecimal("3600000"));
        tour9.setLocation("Cần Thơ");
        tour9.setDays(3);
        tour9.setStartDate(LocalDate.now().plusDays(11));
        tour9.setMaxGuests(20);
        tour9.setDescription("Khám phá miền Tây sông nước, chợ nổi Cái Răng và văn hóa miền sông nước.");
        tours.add(tour9);

        Tour tour10 = new Tour();
        tour10.setName("Tour Hội An - Bà Nà Hills 2N1Đ");
        tour10.setImageUrl("https://picsum.photos/seed/hoian/800/400");
        tour10.setPrice(new BigDecimal("2900000"));
        tour10.setDiscount(new BigDecimal("18")); // Giảm 18%
        tour10.setLocation("Hội An");
        tour10.setDays(2);
        tour10.setStartDate(LocalDate.now().plusDays(9));
        tour10.setMaxGuests(24);
        tour10.setDescription("Phố cổ Hội An về đêm và cầu vàng Bà Nà Hills - điểm đến không thể bỏ qua.");
        tours.add(tour10);

        Tour tour11 = new Tour();
        tour11.setName("Tour Côn Đảo 4N3Đ");
        tour11.setImageUrl("https://picsum.photos/seed/condao/800/400");
        tour11.setPrice(new BigDecimal("6500000"));
        tour11.setLocation("Côn Đảo");
        tour11.setDays(4);
        tour11.setStartDate(LocalDate.now().plusDays(20));
        tour11.setMaxGuests(15);
        tour11.setDescription("Thiên đường biển đảo hoang sơ với bãi biển đẹp và lịch sử cách mạng.");
        tours.add(tour11);

        Tour tour12 = new Tour();
        tour12.setName("Tour Tam Cốc - Bích Động 2N1Đ");
        tour12.setImageUrl("https://picsum.photos/seed/tamcoc/800/400");
        tour12.setPrice(new BigDecimal("2200000"));
        tour12.setDiscount(new BigDecimal("30")); // Giảm 30%
        tour12.setLocation("Ninh Bình");
        tour12.setDays(2);
        tour12.setStartDate(LocalDate.now().plusDays(4));
        tour12.setMaxGuests(30);
        tour12.setDescription("Hạ Long trên cạn với hang động và cảnh quan núi non hùng vĩ.");
        tours.add(tour12);
    }

    public List<Tour> findAll() {
        return new ArrayList<>(tours);
    }

    public Optional<Tour> findById(Long id) {
        return tours.stream().filter(t -> t.getId().equals(id)).findFirst();
    }

    public void save(Tour tour) {
        if (tour.getId() == null) {
            tours.add(tour);
        } else {
            deleteById(tour.getId());
            tours.add(tour);
        }
    }

    public void deleteById(Long id) {
        tours.removeIf(t -> t.getId().equals(id));
    }

    public List<Tour> search(String location, BigDecimal maxPrice, Integer days) {
        return tours.stream()
                .filter(t -> location == null || location.isBlank()
                        || t.getLocation().toLowerCase().contains(location.toLowerCase()))
                .filter(t -> maxPrice == null || t.getPrice().compareTo(maxPrice) <= 0)
                .filter(t -> days == null || t.getDays().equals(days))
                .collect(Collectors.toList());
    }
}


