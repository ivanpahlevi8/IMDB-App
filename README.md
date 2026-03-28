# 🎬 Global Entertainment Tracker (IMDB Client)
**A highly scalable mobile application for tracking, discovering, and bookmarking global movies and TV series.**

[![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS-blue)](#)
[![Tech Stack](https://img.shields.io/badge/stack-Flutter%20%2F%20Dart-brightgreen)](#)
[![Architecture](https://img.shields.io/badge/architecture-Clean%20Architecture-orange)](#)

---

## 📱 Project Overview
This application serves as a comprehensive entertainment discovery platform, pulling real-time data to showcase trending, popular, and upcoming movies and series. 

Built with **Clean Architecture**, this project demonstrates my ability to design highly scalable mobile applications that elegantly juggle asynchronous API calls, robust local data storage, and complex navigation flows. The system is designed to handle massive amounts of media data while maintaining a smooth, responsive user interface.

---

## ✨ Core Features

### 1. Dynamic Media Feeds
* **Categorized Discovery:** Users can seamlessly browse horizontally scrolling feeds for "Top Rated," "Popular," and "Box Office" movies and TV series.
* **Deep Details:** Selecting any media card opens a detailed view featuring high-resolution posters, IMDB ratings, and comprehensive plot synopses.

### 2. Global "Upcoming" Radar
* **Region-Specific Tracking:** A dedicated exploration tab allows users to view upcoming movie and TV series releases categorized specifically by country of origin (featuring an intuitive UI with national flags).
* **Release Timelines:** Displays exact release dates for global tracking.

### 3. Offline Bookmarking System
* **Local Persistence:** Users can "Save to Local" directly from the media feeds. 
* **Bookmark Dashboards:** Dedicated, segregated pages for Bookmarked Movies and Bookmarked Series, allowing users to curate their personal watchlists.
* **State Synchronization:** Adding or deleting a bookmark instantly updates the UI across the entire app without requiring network calls.

---

## 🛠️ Technical Implementation & Architecture

### **Clean Architecture**
The project was built from the ground up using **Clean Architecture** principles. By strictly separating the Presentation (UI), Domain (Business Logic), and Data (API/Local DB) layers, the app is highly maintainable, testable, and prepared for future feature scaling without accumulating technical debt.

### **Advanced State Management**
Implemented modern state management to handle complex data streams. This ensures that when a user bookmarks a movie on the Home Feed, the Bookmark Page and the Movie Detail Page instantly reflect that state change, providing a flawless user experience free of desync issues.

### **Local Storage Integration**
Engineered a robust local database layer (e.g., using Hive/SQLite/Room) to handle the "Save to Local" bookmarking functionality. This allows users to access their saved watchlists instantly, even offline.

### **Declarative Navigation with Go Router**
Utilized **Go Router** for sophisticated, context-free navigation. This setup handles deep nested routing smoothly—allowing users to seamlessly transition from a broad "Country List" down to an "Upcoming Movie Feed" and finally into a "Specific Movie Detail" screen, while maintaining perfect back-stack behavior.

---

## 📸 Interface Preview
*(Note: Replace the placeholders with your actual screenshot paths)*

| Media Feeds | Global Upcoming | Local Bookmarks |
| :---: | :---: | :---: |
| ![Home/Feeds](link-to-movie-page-image) | ![Upcoming](link-to-upcoming-image) | ![Bookmarks](link-to-bookmark-image) |

---

## 🚀 How to Run Locally

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/ivanpahlevi8/IMDB-App.git](https://github.com/ivanpahlevi8/IMDB-App.git)
