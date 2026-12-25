using TravelApplication.DTOs;

namespace TravelApplication.Services
{
    public interface IPlaceService
    {
        Task<IEnumerable<PlaceDTO>> GetAllPlaceAsync();
    }
}
