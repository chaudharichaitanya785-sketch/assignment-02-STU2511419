// OP1: insertMany() — insert all 3 documents
db.products.insertMany([
  {
    _id: "E001",
    name: "Samsung 55-inch Smart TV",
    category: "Electronics",
    price: 55000,
    brand: "Samsung",
    warranty_years: 2,
    specifications: {
      screen_size: "55 inches",
      resolution: "4K",
      voltage: "220V"
    },
    features: ["Smart TV", "HDR", "WiFi Enabled"],
    stock: 25
  },
  {
    _id: "C001",
    name: "Men's Casual Shirt",
    category: "Clothing",
    price: 1200,
    brand: "Zara",
    size_options: ["S", "M", "L", "XL"],
    material: "Cotton",
    color: "Blue",
    ratings: {
      average: 4.3,
      reviews: 120
    },
    stock: 100
  },
  {
    _id: "G001",
    name: "Amul Milk 1L",
    category: "Groceries",
    price: 60,
    brand: "Amul",
    expiry_date: new Date("2024-12-28"),
    nutritional_info: {
      calories: 150,
      protein: "8g",
      fat: "8g"
    },
    ingredients: ["Milk"],
    stock: 200
  }
]);

// OP2: find() — retrieve all Electronics products with price > 20000
db.products.find({
  category: "Electronics",
  price: { $gt: 20000 }
});

// OP3: find() — retrieve all Groceries expiring before 2025-01-01
db.products.find({
  category: "Groceries",
  expiry_date: { $lt: new Date("2025-01-01") }
});

// OP4: updateOne() — add a "discount_percent" field to a specific product
db.products.updateOne(
  { _id: "E001" },
  { $set: { discount_percent: 10 } }
);

// OP5: createIndex() — create an index on category field
db.products.createIndex({ category: 1 });

// Explanation:
// Indexing the "category" field improves query performance for operations
// that frequently filter by category (e.g., Electronics, Clothing, Groceries).
// This reduces full collection scans and speeds up read operations.