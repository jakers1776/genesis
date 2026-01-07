//
//  genesisApp.swift
//  genesis
//
//  Created by admin on 1/7/26.
//

import SwiftUI

@main
struct FilesTextEditorApp: App {
    var body: some Scene {
        DocumentGroup(newDocument: TextFileDocument()) { file in
            DocumentEditorView(document: file.$document)
        }
    }
}

