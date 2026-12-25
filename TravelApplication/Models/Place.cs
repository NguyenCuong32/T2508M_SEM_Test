namespace TravelApplication.Models
{

    public class Place
    {
        public int Id { get; set; }

        public string Name { get; set; } = string.Empty;

        public string Country { get; set; } = string.Empty;

        public string? Description { get; set; }

        public string? ImageUrl { get; set; }

        public decimal Rating { get; set; }

        public bool IsPopular { get; set; }
    }
}
