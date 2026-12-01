using System;

namespace BridalWearEcommerce.Models
{
    public class BridalProduct
    {
        public int ProductId { get; set; }
        public string ProductName { get; set; }
        public string Category { get; set; }
        public string FabricType { get; set; }
        public string Size { get; set; }
        public string CustomizationDetails { get; set; }
        public decimal Price { get; set; }
        public decimal AlterationCharges { get; set; }
        public int StockQuantity { get; set; }
        public string ImageUrl { get; set; }

        public BridalProduct()
        {
            ProductName = string.Empty;
            Category = string.Empty;
            FabricType = string.Empty;
            Size = "Standard";
            CustomizationDetails = "None";
            ImageUrl = "~/Images/default-dress.jpg";
        }

        public BridalProduct(int productId, string productName, string category, string fabricType,
                             string size, decimal price, decimal alterationCharges, int stockQuantity, string imageUrl)
        {
            ProductId = productId;
            ProductName = productName;
            Category = category;
            FabricType = fabricType;
            Size = size;
            Price = price;
            AlterationCharges = alterationCharges;
            StockQuantity = stockQuantity;
            ImageUrl = imageUrl;
            CustomizationDetails = "Standard Fitting";
        }

        public bool IsAvailable()
        {
            return StockQuantity > 0;
        }

        public decimal CalculateTotalPrice(int orderQuantity)
        {
            decimal baseTotal = Price * orderQuantity;
            decimal totalAlteration = AlterationCharges * orderQuantity;
            return baseTotal + totalAlteration;
        }
    }
}