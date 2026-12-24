# PocketPath — Smart Student Budget

Plan smarter. Spend better.

## About the Project

PocketPath is an offline personal budgeting mobile application designed to help students and individuals manage their money more effectively.

The application allows users to set weekly budgets, record expenses and plan upcoming expenses. It also calculates recommended daily spending limits and alerts users when their daily expenses exceed their budget.

PocketPath helps users understand their spending habits, control unnecessary expenses, and make better financial decisions.

## Project Objectives

- Help users manage their weekly budgets.

- Track daily expenses.

- Calculate recommended daily spending limits.

- Notify users when they exceed their daily spending limit.

- Help users plan upcoming expenses before spending money.

- Allow users to review their previous spending activities.

## Main Features

| Feature | Description |
|---|---|
| Budget and Allowance Management| Set weekly budgets. |
| Daily Spending Entry | Record expenses |
| Automatic Daily Spending Limit| Calculate a recommended daily spending amount. |
| Overspending Alert | Display a warning when daily spending exceeds the spending limit. |
| Planned Expenses | Plan upcoming expenses.|
| Expenses | Review previous spending.|


## Application Architecture

The project follows a layered structure:

- **Model**: The app's data, such as `BudgetSetup`, `Expense`, `PlannedExpenses` and `DayBar`.
- **Service**: Business logic, calculations and validation.
- **UI**: Screens and reusable widgets.
- **Test**: Tests business operations and verifies expected results.


## Project Structure
```
pocket_path/
├── assets/
├── lib/
│   ├── data/       # sample data for the demo
│   ├── model/
│   ├── service/
│   ├── ui/
│   │   ├── screens/
│   │   └── widgets/
│   └── main.dart
└── test/
```

## Getting Started

```bash
flutter pub get
flutter run
```

## Running Tests

```bash
flutter test
```


## Limitations

- Data is not saved after the app closes.
- A new week does not reset the budget yet.


## G2 Team 07 

- Hai Socheat 
- Bun Sarim   

