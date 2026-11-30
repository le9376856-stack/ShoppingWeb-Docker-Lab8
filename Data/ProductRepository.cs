
using Microsoft.Data.SqlClient;
using ShoppingWeb.Models;

namespace ShoppingWeb.Data
{
	public class ProductRepository
	{
		private readonly string _connectionString;

		public ProductRepository(IConfiguration configuration)
		{
			_connectionString =
				configuration.GetConnectionString("DefaultConnection")
				?? throw new InvalidOperationException(
					"Chua cau hinh DefaultConnection");
		}

		public async Task<List<Product>> GetAllAsync()
		{
			var products = new List<Product>();

			using var connection =
				new SqlConnection(_connectionString);

			await connection.OpenAsync();

			const string sql = @"
                SELECT Id, ProductName, Price
                FROM dbo.Products
                ORDER BY Id";

			using var command =
				new SqlCommand(sql, connection);

			using var reader =
				await command.ExecuteReaderAsync();

			while (await reader.ReadAsync())
			{
				products.Add(new Product
				{
					Id = reader.GetInt32(0),
					ProductName = reader.GetString(1),
					Price = reader.GetDecimal(2)
				});
			}

			return products;
		}
	}
}
