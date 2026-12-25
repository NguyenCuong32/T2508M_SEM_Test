using Microsoft.EntityFrameworkCore;
using TravelApplication.Models;

namespace TravelApplication.Data
{
    public class TravelDbContext : DbContext
    {
        public TravelDbContext(
            DbContextOptions<TravelDbContext> options)
            : base(options)
        {
        }

        public DbSet<Place> Places { get; set; }
    }
}
