//
//  ContentView.swift
//  genesis
//
//  Created by admin on 1/7/26.
//

import SwiftUI

struct TextFile: Identifiable, Hashable {
    let id = UUID()
    let url: URL

    var name: String { url.lastPathComponent }
}

struct ContentView: View {
    @State private var files: [TextFile] = []
    @State private var selected: TextFile?
    @State private var showNewFilePrompt = false
    @State private var newFileName = "Untitled.txt"

    var body: some View {
        NavigationStack {
            List(files) { file in
                Button(file.name) {
                    selected = file
                }
            }
            .navigationTitle("My Files")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        newFileName = "Untitled.txt"
                        showNewFilePrompt = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
                ToolbarItem(placement: .topBarLeading) {
                    Button("Refresh") { loadFiles() }
                }
            }
            .onAppear { loadFiles() }
            .navigationDestination(item: $selected) { file in
                EditorView(fileURL: file.url)
            }
            .alert("New File", isPresented: $showNewFilePrompt) {
                TextField("Filename", text: $newFileName)
                Button("Create") { createFile(named: newFileName) }
                Button("Cancel", role: .cancel) { }
            } message: {
                Text("Enter a name like Notes.txt")
            }
        }
    }

    private func documentsDirectory() -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }

    private func loadFiles() {
        let dir = documentsDirectory()
        let urls = (try? FileManager.default.contentsOfDirectory(
            at: dir,
            includingPropertiesForKeys: nil,
            options: [.skipsHiddenFiles]
        )) ?? []

        self.files = urls
            .filter { $0.pathExtension.lowercased() == "txt" }
            .sorted { $0.lastPathComponent.lowercased() < $1.lastPathComponent.lowercased() }
            .map { TextFile(url: $0) }
    }

    private func createFile(named name: String) {
        let cleanName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanName.isEmpty else { return }

        let url = documentsDirectory().appendingPathComponent(cleanName)
        if !FileManager.default.fileExists(atPath: url.path) {
            try? "".write(to: url, atomically: true, encoding: .utf8)
        }
        loadFiles()
        selected = TextFile(url: url)
    }
}

struct EditorView: View {
    let fileURL: URL
    @State private var text: String = ""
    @State private var status: String = ""

    var body: some View {
        VStack(spacing: 0) {
            TextEditor(text: $text)
                .font(.body)
                .padding()

            Divider()

            HStack {
                Button("Save") { save() }
                Spacer()
                Text(status).font(.footnote).foregroundStyle(.secondary)
            }
            .padding()
        }
        .navigationTitle(fileURL.lastPathComponent)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { load() }
    }

    private func load() {
        do {
            text = try String(contentsOf: fileURL, encoding: .utf8)
            status = "Loaded"
        } catch {
            text = ""
            status = "Couldn’t load"
        }
    }

    private func save() {
        do {
            try text.write(to: fileURL, atomically: true, encoding: .utf8)
            status = "Saved"
        } catch {
            status = "Save failed"
        }
    }
}

