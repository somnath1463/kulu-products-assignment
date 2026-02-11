//
//  LoaderView.swift
//  KuluAssignment
//
//  Created by Somnath Mandhare on 11/02/26.
//

import SwiftUI

struct LoaderView: View {
    var body: some View {
        ProgressView("Loading...")
            .progressViewStyle(CircularProgressViewStyle())
            .padding()
    }
}
