using System.Collections.Generic;
using program3.Models;

namespace program3.Data
{
    public static class MobilePhoneData
    {
        public static List<MobilePhone> GetMobilePhones()
        {
            return new List<MobilePhone>
            {
                new MobilePhone { Id = 1, Name = "iPhone 14", Brand = "Apple", Price = 999.99m, ImageUrl = "Images/iphone.jpg" },
                new MobilePhone { Id = 2, Name = "Galaxy S23", Brand = "Samsung", Price = 849.99m, ImageUrl = "Images/Galaxy.jpg" },
                new MobilePhone { Id = 3, Name = "Pixel 7", Brand = "Google", Price = 599.99m, ImageUrl = "Images/pixel.jpg" }
            };
        }
    }
}
