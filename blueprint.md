# VCafe Eats - Application Blueprint

## Overview

VCafe Eats is a modern Flutter application for a cafe or restaurant, allowing users to browse food, manage a cart, and place orders. It includes a role-based system with a separate dashboard for admins to view all customer orders and manage the menu. The app is built with Firebase for authentication and data storage.

## Style & Design

*   **Design System:** Material Design 3
*   **Color Scheme:** A warm palette seeded from `Colors.deepOrange`, with support for both Light and Dark modes.
*   **Typography:** Custom fonts from `google_fonts` (`Bebas Neue` for headlines, `Lato` for body text).
*   **Iconography:** Standard Material Icons.
*   **Layout:** Responsive grid layout for the home screen.

## Features Implemented

*   **Theme Management:** A `ThemeProvider` to toggle between Light and Dark modes.
*   **Authentication & Roles (Firebase):**
    *   `AuthProvider` manages user state (email/password sign-up and login).
    *   **Role-Based Access Control:** A `role` field in each user's Firestore document (`customer` or `admin`).
    *   The `AuthProvider` fetches the user's role on login, enabling conditional UI elements.
*   **Navigation (`go_router`):
    *   Declarative routing for all screens.
    *   Authentication-aware redirects to protect routes.
    *   Admin-only routes are protected from non-admin users.
*   **Data Models:**
    *   `FoodItem`: Represents food items with an `isAvailable` flag.
    *   `Order`: Represents a customer's order.
    *   `AppUser`: Represents a user with a specific role.
*   **State Management (`provider`):**
    *   `CartProvider`: Manages the shopping cart.
    *   `AuthProvider`: Manages authentication and user roles.
*   **Backend (Firebase):**
    *   **Firestore:** 
        *   `orders` collection for order storage.
        *   `users` collection for user data and roles.
        *   `food_items` collection for all food items, replacing the mock service.
*   **Services:**
    *   `OrderService`: Handles interactions with the `orders` collection.
    *   `UserService`: Manages user data in the `users` collection.
    *   `FoodService`: Manages food items in Firestore, including fetching all items, only available items, and updating item availability.
*   **Screens:**
    *   **Home Screen (`/`):**
        *   Displays a grid of **only available** food items.
        *   The `AppBar` includes a conditional "Admin" button visible only to admins and a logout button.
    *   **Details Screen (`/details/:id`):** Shows details for a single food item.
    *   **Cart Screen (`/cart`):** Lists cart items and allows users to place an order.
    *   **Login & Sign-Up Screens (`/login`, `/signup`):** Standard authentication forms.
    *   **Admin Screen (`/admin`):**
        *   A tabbed dashboard accessible only to admins.
        *   **View Orders Tab:** Displays a real-time list of all orders from Firestore.
        *   **Manage Menu Tab:** Allows admins to toggle the `isAvailable` status of each food item.

*   **Error Handling & Logging:** Uses `dart:developer` for logging.

## Current Request: Admin Menu Management

This implementation allows admins to control the availability of food items.

**Steps:**
1.  Added the `isAvailable` boolean property to the `FoodItem` model.
2.  Migrated the food item data from a mock service to a `food_items` collection in Firestore using a one-time migration script.
3.  Updated the `FoodService` to fetch items from Firestore and added a method to update a food item's availability.
4.  Enhanced the `AdminScreen` with a `TabBar` to separate "View Orders" from the new "Manage Menu" functionality.
5.  Implemented a "Manage Menu" tab where admins can see all food items and use a `SwitchListTile` to toggle their availability.
6.  Modified the `HomeScreen` to only fetch and display food items where `isAvailable` is true.
