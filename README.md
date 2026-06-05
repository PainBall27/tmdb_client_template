# TMDB Client Template

Starter Flutter project for the Stepik Flutter course.

This repository is intentionally simple. It is the starting point for building a
TMDB client step by step during the course, beginning with Provider and
ChangeNotifier and later migrating to BLoC and Clean Architecture.

## What is included

- Minimal Flutter app root.
- Material UI on non-iOS platforms.
- Cupertino UI on iOS.
- Environment variables through `flutter_dotenv`.
- Basic analyzer and widget test setup.
- GitHub Actions workflow for analyze and tests.

## What is intentionally not included

This starter does not contain TMDB API integration, Provider models, BLoC,
Clean Architecture, Hive, persistence, or production features. Students will add
these pieces in the following lessons.

## Getting started

Install dependencies:

```sh
flutter pub get
```

Create a local `.env` file from the example:

```sh
cp .env.example .env
```

Open `.env` and replace `put_your_key_here` with your TMDB API key:

```env
TMDB_API_KEY=put_your_key_here
TMDB_BASE_URL=https://api.themoviedb.org/3
```

You can get a TMDB API key at
[the TMDB API settings page](https://www.themoviedb.org/settings/api).

Run the app:

```sh
flutter run
```

## Course roadmap

In the next lessons, students will add:

- Dio API client for TMDB.
- Movie models.
- Now Playing movie list.
- Movie details screen.
- Search.
- Favorites.
- Loading, error, and empty states.
- Migration to BLoC and Clean Architecture.

## Checks

Run static analysis:

```sh
flutter analyze
```

Run tests:

```sh
flutter test
```
