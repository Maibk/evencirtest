# Evencirtest - Flutter Interview Task

A Flutter application demonstrating advanced UI implementation, state management with GetX, and clean architecture.

## 1. Dependencies Used & Why

*   **`get`**: Used for robust state management (reactive programming) and route management. It allows for a clean separation of logic and UI. (Reason of choice was lighweight and non-complex app)
*   **`flutter_svg`**: Necessary for rendering high-quality SVG assets (icons and illustrations) as required by the design.
*   **`intl`**: Used for date formatting (e.g., displaying "MMMM d" in the calendar) to ensure proper localization and format consistency.

## 2. Project Structure

The project follows a Clean Architecture approach separating concerns into Views, Controllers, Models, and Utilities.

```
lib/
 ├── controller/    # Business logic and state management (GetX Controllers).
                    # - MoodController: Manages mood selection and slider logic.
                    # - NavigationController: Handles bottom navigation state.
                    # - NutritionController: Manages calendar and nutrition logic.
                    # - PlanController: Handles workout scheduling and drag-and-drop.
 ├── model/         # Data models defining proper structures (e.g., Workout, MoodOption).
 ├── utils/         # Helper files for Assets, Colors, and Constants to maintain consistency.
 ├── view/          # UI Screens (StatelessWidgets).
                    # - MainWrapper: Main layout with BottomNavigationBar.
                    # - NutritionScreen: Dashboard for nutrition and hydration.
                    # - PlanScreen: Drag-and-drop training calendar.
                    # - MoodScreen: Interactive circular mood slider.
 ├── widgets/       # Reusable UI components (e.g., CircularSlider, CalendarBottomSheet).
 └── main.dart      # Application entry point.
```

## 3. App Screenshots

| Nutrition Screen | Training Calendar | Mood Tracker |
|:---:|:---:|:---:|
| ![Nutrition](https://raw.githubusercontent.com/Maibk/evencirtest/6a3f1b8a14dbede3e745c067d7c109aa4dd529b0/Nutrition%20Screen.jpg) | ![Plan](https://raw.githubusercontent.com/Maibk/evencirtest/6a3f1b8a14dbede3e745c067d7c109aa4dd529b0/Plan%20Sceen.jpg) | ![Mood](https://raw.githubusercontent.com/Maibk/evencirtest/6a3f1b8a14dbede3e745c067d7c109aa4dd529b0/Mood%20Screen.jpg) |


## 4. App Video

A demonstration of the app's flow, including the custom calendar, drag-and-drop workout planning, and interactive mood slider.

[Watch App Demo Video](https://drive.google.com/file/d/1F1ON7WevG1hl98ghM9DLoR1O_OoEUQI1/view?usp=sharing)

## 5. App APK

Download the latest APK to test the application on an Android device.

[Download APK](https://drive.google.com/file/d/1tzC2-tiBaUeUOKkCBaZd6kH75yXb9YGR/view?usp=sharing)
[Download APK](https://drive.google.com/file/d/1tzC2-tiBaUeUOKkCBaZd6kH75yXb9YGR/view?usp=sharing)

