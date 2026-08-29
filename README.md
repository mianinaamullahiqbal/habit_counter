# Habit Counter

A simple and lightweight Flutter app to track daily habits like drinking water, doing pushups, and reading pages — built to practice **GetX state management**.

## 📱 Overview

Habit Counter lets you track how many times you've completed a habit today. Each activity has its own counter that you can increment or decrement, and the app keeps a running total of all activities combined.

## ✨ Features

- Add/track multiple daily activities (Water, Pushup Count, Pages Read)
- Increment (+) and decrement (−) counters for each activity
- Live "Total Today" summary that updates automatically
- Reset all counters back to zero with one tap
- Clean, minimal UI with icon-based activity cards

## 🛠️ Tech Stack

- **Flutter** — UI framework
- **Dart** — programming language
- **GetX** — state management (used here to practice reactive state updates with `setState`-style simplicity)

## 📂 Project Structure

```
lib/
 ├── main.dart          # App entry point
 ├── controllers/       # GetX controllers (habit counter logic)
 ├── models/            # Activity/habit models
 └── screens/           # UI screens and widgets
```

## 🎯 What I Learned

This project was built to practice:
- Managing and updating state reactively using **GetX**
- Structuring a small Flutter app with clean, minimal UI
- Building reusable widgets for repeated UI elements (activity cards)

## 🚀 Getting Started

1. Clone the repo
   ```
   git clone https://github.com/mianinaamullahiqbal/habit-counter.git
   ```
2. Get dependencies
   ```
   flutter pub get
   ```
3. Run the app
   ```
   flutter run
   ```

## 📸 Screenshot

<img width="628" height="990" alt="image" src="https://github.com/user-attachments/assets/e7173562-a158-43b5-9e64-0574177c9969" />


## 👤 Author

**Mian Inaam**
GitHub: [@mianinaamullahiqbal](https://github.com/mianinaamullahiqbal)
