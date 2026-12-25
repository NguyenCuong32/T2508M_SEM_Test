package Model;

public class Place {
    private Long id;
    private String name;
    private String imageUrl;
    private double rating;
    private boolean isFavorite;

    public Place(Long id, String name, String imageUrl, double rating, boolean isFavorite) {
        this.id = id;
        this.name = name;
        this.imageUrl = imageUrl;
        this.rating = rating;
        this.isFavorite = isFavorite;
    }

    public Long getId() {return id;}
    public String getName() { return name; }
    public String getImageUrl() { return imageUrl; }
    public double getRating() { return rating; }
    public boolean isFavorite() { return isFavorite; }
}
