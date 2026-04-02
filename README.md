# LeagueDemo

LeagueDemo is a simple iOS demo app built in SwiftUI.

The goal of this project is to demonstrate clean code practices, MVVM architecture, and API integration through a small functional feature.

## Features

- Load leagues from TheSportsDB API
- Search leagues with auto-completion
- Select a league
- Display its teams
- Teams are:
  - sorted in reverse alphabetical order
  - filtered to keep one out of two

## Tech Stack

- Swift & SwiftUI
- MVVM architecture
- async/await
- URLSession
- Lightweight dependency injection

## Project Structure

- **Domain**: business models & protocols  
- **Data**: API, DTOs, repositories  
- **Features**: views & view models  
- **App**: app entry point & dependencies  

## API

Data comes from [TheSportsDB](https://www.thesportsdb.com/api.php)

## Purpose

This app was built as part of a technical interview exercise.
