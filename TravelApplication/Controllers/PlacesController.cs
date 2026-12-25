using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using TravelApplication.DTOs;
using TravelApplication.Services;

namespace TravelApplication.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class PlacesController : ControllerBase
    {
        private readonly IPlaceService _placeService;

        public PlacesController(IPlaceService placeService)
        {
            _placeService = placeService;
        }

        [HttpGet]
        public async Task<ActionResult<IEnumerable<PlaceDTO>>> GetAllPlace()
        {
            var places = await _placeService.GetAllPlaceAsync();

            return Ok(places);
        }
    }
}
