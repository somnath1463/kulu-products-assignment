# 📦 Kulu Products – iOS Assignment

## 🚀 Overview

This is a SwiftUI-based iOS application that displays a paginated list of products fetched from a remote API. Users can browse products and view detailed information with proper loading and error handling states.

The project demonstrates clean architecture, modern Swift concurrency, and defensive pagination handling.

---

## 🏗 Architecture

The app follows **MVVM architecture**:

- SwiftUI for UI  
- ViewModel for state & business logic  
- URLSession + Codable for networking  
- Protocol-based networking for separation of concerns  
- Async/Await for API calls  

---

## ✨ Features

### 📋 Product List
- Infinite scroll pagination  
- Lazy loading  
- Loading & No Data states  
- Smooth scrolling  

### 📄 Product Detail
- Image loading with Kingfisher (caching + retry)  
- Title, category, brand, stock  
- Price formatting  
- ⭐ Dynamic rating stars  
- Dynamically rendered specifications  

### ❌ Error Handling
- Dedicated full-screen error view  
- Internet error detection  
- Retry functionality  

---

## 📡 API
https://fakeapi.net/products?page=0&limit=10&category=electronics

Pagination is handled defensively by checking returned data due to inconsistent backend metadata.

---

## 🛠 Technologies

- SwiftUI  
- MVVM  
- URLSession  
- Codable  
- Async/Await  
- Kingfisher  

---

## ▶️ How to Run

1. Clone the repository  
2. Open in Xcode (iOS 15+)  
3. Build & Run  

---

## 👨‍💻 Author

Somnath Mandhare  
iOS Developer

