using TravelApplication.DTOs;
using TravelApplication.Repositories;

namespace TravelApplication.Services
{
    public class PlaceService : IPlaceService
    {
        private readonly IPlaceRepository _repository;

        public PlaceService(IPlaceRepository repository)
        {
            _repository = repository;
        }

        public async Task<IEnumerable<PlaceDTO>> GetAllPlaceAsync()
        {
            var places = await _repository.GetAllPlaceAsync();

            return places.Select(p => new PlaceDTO
            {
                Id = p.Id,
                Name = p.Name,
                Country = p.Country,
                Description = p.Description,
                ImageUrl = p.ImageUrl,
                Rating = p.Rating,
                IsPopular = p.IsPopular
            });
        }
    }
}
