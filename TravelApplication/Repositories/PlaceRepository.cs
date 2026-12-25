using Microsoft.EntityFrameworkCore;
using TravelApplication.Data;
using TravelApplication.Models;

namespace TravelApplication.Repositories
{
    public class PlaceRepository : IPlaceRepository
    {
        private readonly TravelDbContext _context;

        public PlaceRepository(TravelDbContext context)
        {
            _context = context;
        }

        public async Task<IEnumerable<Place>> GetAllPlaceAsync()
        {
            return await _context.Places
                .AsNoTracking()
                .ToListAsync();
        }
    }
}
