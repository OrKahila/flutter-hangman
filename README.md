## Hangman Game – Flutter

This project is a Hangman game built with Flutter.
The main goal was not only to implement the game itself, but to design it in a clean, scalable, and maintainable way, following best practices for Flutter applications.

I focused heavily on:
• Clear separation between UI and business logic
• Predictable state management
• Readability and extensibility
• Preparing the architecture for future backend integration

## Game Modes

1️ Single Player Mode
• The app randomly selects a word from a local word list (with a backup list in case the local list didn't load)
• The player guesses letters until:
• Win – all letters are revealed.
• Loss – the maximum number of incorrect attempts is reached.

    Displays:
    •	Masked word
    •	Hangman visual progression
    •	Remaining attempts
    •	Incorrect guesses
    •	Letters pad
    •	Option to restart the game or return to the main menu.

2 Two Player Mode
• Both players play against the app using the same local word list.

    Flow:
    1.	Players optionally enter their names
    2.	A random word is selected
    3.	One player plays a full round.
    4.	If the player wins, they earn 1 point.
    5.	The next round switches to the other player.

    Displays:
    •	Active player
    •	Current round number
    •	Scoreboard for both players
    •	Hangman gameplay

    A dialog appears at the end of each round with:
    •	Round result
    •	Updated score
    •	Option to continue to the next round or return to the main menu.

## Architecture Overview

From the beginning, I treated this project as something that could grow, not as a one-off demo.

High level structure:

UI (Screens & Widgets)
↓
Application Layer (BLoC)
↓
Domain Layer (Entities & Game Rules)
↓
Data Layer (Repositories & Data Sources)

Why this structure?

• The UI is completely dumb — it only renders data and reacts to state.
• All game rules and logic live outside the UI.
• State changes are explicit and predictable.
• Each layer has a single responsibility.

## Separation of Logic and UI

Business Logic

All core game logic is centralized in the domain layer:
HangmanRulesService:
• Validates guesses
• Determines win/loss
• Calculates masked word
Domain entities:
• HangmanGameState
• Player

This ensures the rules are:
• Easy to test
• Easy to reuse
• Independent of Flutter widgets

State Management

I used the BLoC pattern to manage game flow and state transitions:
• SinglePlayerBloc
• TwoPlayerBloc

Dependency Injection

The project uses GetIt for dependency injection.

Injected dependencies include:
• Repositories
• Rule services
• BLoCs

## How the design anticipates a future backend

Although the game currently uses a local word list, the architecture is intentionally designed to support a backend later

This is Achieved by:
• Word fetching is abstracted behind a WordRepository
• The current implementation reads from a local asset (words.txt)
• Switching to:
• REST API
• Firebase
• Any remote service

would only require creating a new repository or data source.

No UI or game logic changes would be needed.

## How to run the project

1. Make sure flutter is installed - run flutter --version
2. Install dependencies - run flutter pub get
3. Run the app - flutter run

## Use of AI Assistance

While working on this assignment, I followed the task instructions carefully and wrote the code myself.
I did not copy-paste generated solutions or rely on pre-built implementations.

I did use an AI model as a learning and consultation tool, mainly to:
• Clarify architectural concepts (e.g. BLoC, dependency injection, separation of concerns)
• Validate design decisions
• Get explanations for topics I wasn’t fully confident about yet
• Discuss alternative approaches and trade-offs

All implementation decisions, structure, and final code were written and adapted by me, with full understanding of how each part works.

I see AI as a productivity and learning accelerator — not as a replacement for reasoning, design, or ownership of the code.

## Design choices & trade-offs (What I chose & what I’d improve)

Hangman Visual Representation

What I chose:
I implemented the hangman drawing using static PNG images, one image per mistake step.
Why:
• It’s extremely clear and predictable.
• Easy to reason about and debug.
• Keeps the UI layer simple and declarative.
• Avoids complex math or rendering logic inside widgets.

What I’d improve:
• Replace the images with a CustomPainter-based hangman.
• Animate each body part appearing using Flutter animations.
• This would allow smoother transitions and full control over styling.

I deliberately avoided CustomPainter here to keep the focus on architecture and game logic, not drawing complexity.

Responsive UI Decisions

What I chose:
• Adaptive layouts for smaller devices.
• Compact letter pad on small screens.
• Avoided hard-coded sizes.

Why:
• Ensures the game is playable even on very small screens (e.g. iPhone SE).
• Keeps UX usable without over-engineering.

What I’d improve:
• Introduce explicit layout breakpoints (small / medium / large).
• Create separate compact widgets instead of conditionals.
• Add accessibility scaling support.
