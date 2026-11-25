# M5A1: Shape Areas

**Kind:** in-lab demo. You follow along while the instructor builds it, then you push it. It is worth 5 points. Searching, AI and helping each other are allowed, because this is practice; record what you used in `SOURCES-AND-ASSISTANCE.md`.

This is week 5, abstraction. An abstract `Shape` says that every shape has an `area()` without saying how to compute it. `Circle` and `Rectangle` each fill that in, and one list prints them all. It is the syllabus shape-area demonstration.

## Before you start

Follow the [setup guide](SETUP.md) to create and clone your private repository, exactly as in M1A0. The repository is named `m5a1-CLASSCODE-USERNAME`.

## What to build

The starter holds the classes you will change. Follow the demo and make these true:

- In `lib/shapes.dart`, `Shape` is an **abstract class** whose `double area();` has no body.
- `Circle(radius)` and `Rectangle(width, height)` each override `area()`. The circle's area is pi times the radius squared. The rectangle's is the width times the height.
- In `lib/shape_demo.dart`, `main()` builds a `List<Shape>` holding a circle of radius 5 and a rectangle of 4 by 6, and prints one line for each: `Circle area: 78.54` and `Rectangle area: 24.00`, with two decimal places.

Run your program with:

```sh
dart run lib/shape_demo.dart
```

## Concepts to follow in the demo

- Why a class is declared `abstract`, and what it cannot do.
- A method with no body, and what Dart requires of every subclass.
- `pi` from `dart:math`.
- One list of the parent type holding different children.

## How it is graded

5 test points, from the tests in this repository. Every activity also checks `student.json`: fill in your full name, student number, school email, class code, GitHub username, `room` and `pcNumber`, all as text.

## Check and save your work

```sh
dart analyze
dart test
```

The tests in your repository are a guide. The instructor grades from the course's own copy of the tests, so do not edit the tests to make them pass.

```sh
git status
git add lib/ student.json SOURCES-AND-ASSISTANCE.md
git commit -m "Complete M5A1"
```

In VS Code, open **Source Control** and choose **Push**, then check that the commit appears on GitHub.

## Submit the exact commit link in Canvas

Open your repository's commit history on GitHub, open the commit with your finished work, copy its full URL (it contains **/commit/**), and submit it in the Canvas assignment for M5A1 using the Website URL option. Submit the commit page, not the repository home page or a screenshot.
