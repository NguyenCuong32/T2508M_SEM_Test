package Model;

import Model.Place;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.awt.*;

@RestController
@RequestMapping("/api")
@CrossOrigin(origin = "*") //Tranh loi khi gap Flutter Web
public class PlaceController {
    @GetMapping("/GetAllPlace")
    public List <Place> getAllPlace(){
        return List.of(
                new Place(1L, "Hoi An", "https://picsum.photos/seed/hoian/400/500", 4.0, true),
                new Place(2L, "Sai Gon", "https://picsum.photos/seed/saigon/400/500", 4.5, true),
                new Place(3L, "Da Nang", "https://picsum.photos/seed/danang/400/500", 4.7, true),
                new Place(4L, "Sa Pa", "https://picsum.photos/seed/sapa/400/500", 4.8, false),
                new Place(5L, "Ha Long", "https://picsum.photos/seed/halong/400/500", 4.6, true),
                new Place(6L, "Phu Quoc", "https://picsum.photos/seed/phuquoc/400/500", 4.4, false)
        );
    }
}
