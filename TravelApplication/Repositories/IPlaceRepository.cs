using TravelApplication.Models;

namespace TravelApplication.Repositories
{

    public interface IPlaceRepository
    {
        Task<IEnumerable<Place>> GetAllPlaceAsync();
    }
}
