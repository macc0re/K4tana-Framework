# KT4

KT4 is the iOS test application for the K4tana Framework.

## Current scope

The first version is a non-operational research dashboard. It displays component metadata and research status; it does not execute exploits, modify iOS, or bypass platform protections.

## Structure

- `KT4App.swift` — application entry point.
- `ContentView.swift` — main navigation and dashboard.
- `K4tanaCore/` — separate Swift package containing research models and registry.

## Requirements

- Xcode 15 or later
- iOS 17 or later

The app is an early scaffold. Device detection, persistent evidence storage, and compatibility evaluation will be added in later iterations.
