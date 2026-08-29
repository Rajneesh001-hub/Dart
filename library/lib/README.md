# Dart Library Project

## Overview
This repository contains a collection of small Dart examples (tasks) that demonstrate basic language features such as classes, constructors, methods, inheritance, mixins, interfaces, collections, and more.

## Directory Structure
```
library/
├─ lib/
│  ├─ main.dart               # Flutter entry point (UI demo)
│  ├─ run_tasks.dart          # Simple console script to run all non‑Flutter tasks
│  ├─ task1_class.dart        # Task 1 – Class example
│  ├─ task2_constructor.dart   # Task 2 – Constructors example
│  ├─ task3_method.dart        # Task 3 – Methods example
│  ├─ task4_inheritance.dart   # Task 4 – Inheritance example
│  ├─ task5_mixin.dart        # Task 5 – Mixin example
│  ├─ task6_interface.dart    # Task 6 – Interface example
│  ├─ task7_list.dart          # Task 7 – List example
│  ├─ task8_map.dart           # Task 8 – Map example (simplified with Book class)
│  ├─ task9_set.dart           # Task 9 – Set example
│  └─ ... (additional task files)
└─ README.md                 # Project description (this file)
```

## Prerequisites
- **Dart SDK** – Install from https://dart.dev/get-dart
- **Flutter SDK** (optional) – Required only for `main.dart` which launches a Flutter UI.

## Running the Console Tasks
The non‑Flutter tasks can be executed with a simple Dart script:
```bash
cd /Users/rajneesharya/Desktop/Dart/library
dart lib/run_tasks.dart
```
This will run `task1()` through `task9()` sequentially and print their output.

## Running the Flutter Demo
If you want to see the Flutter UI example, run:
```bash
flutter run lib/main.dart
```
The Flutter app displays a basic counter and demonstrates how the tasks could be integrated into a UI.

## Customising the Examples
Feel free to edit any of the `taskX_*.dart` files to experiment with different data or add new tasks. The `run_tasks.dart` script will automatically pick up new functions as long as they are imported and called in `main()`.

---
*Created by Antigravity – your AI coding assistant.*
