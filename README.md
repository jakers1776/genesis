# iOS Files Text Editor

A minimal iOS text editor built with **SwiftUI** that integrates directly with the **Files app**.  
Users can create, open, edit, and save plain text files (`.txt`) in **On My iPhone/iPad** or **iCloud Drive** using Apple’s native document-based app architecture.

## Features

- 📁 Full integration with the iOS **Files app**
- ✍️ Edit plain text files using a clean text editor
- 💾 Automatic saving via `FileDocument`
- ☁️ Works with **local storage and iCloud Drive**
- 🧱 Simple, modern SwiftUI architecture

## Tech Stack

- Swift
- SwiftUI
- `DocumentGroup`
- `FileDocument`
- Uniform Type Identifiers (`UTType`)

## Requirements

- iOS 16.0+
- Xcode 15+
- Swift 5.9+

## Project Structure

├── FilesTextEditorApp.swift # App entry point (DocumentGroup)

├── TextFileDocument.swift # FileDocument implementation

├── DocumentEditorView.swift # Text editor UI


## How It Works

This app is a **document-based app**, meaning:
- The system handles file creation, opening, and saving
- Files live in the user’s chosen location (Files app)
- Autosave is handled automatically by SwiftUI

The app uses `DocumentGroup`, which provides native file browser UI and lifecycle management.

## Running the App

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/ios-files-text-editor.git

2. Open the project in Xcode

3. Select an iOS simulator or device

4. Build & run ▶️
