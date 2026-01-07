//
//  DocumentEditorView.swift
//  genesis
//
//  Created by admin on 1/7/26.
//

import SwiftUI

struct DocumentEditorView: View {
    @Binding var document: TextFileDocument

    var body: some View {
        TextEditor(text: $document.text)
            .font(.body)
            .padding()
            .navigationTitle("Text")
    }
}
