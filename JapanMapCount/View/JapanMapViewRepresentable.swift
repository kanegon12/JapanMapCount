//
//  JapanMapViewRepresentable.swift
//  JapanMapCount
//
//  Created by kokushi on 2026/08/03.
//

import SwiftUI

struct JapanMapViewRepresentable: UIViewRepresentable {
    // 訪問済みの県
    let visitedPrefectureNumbers: Set<Int>
    // 訪問回数 [都道府県: 訪問回数]
    let prefectureCounts: [Int: Int]
    // タップした時の処理
    let onPrefectureTap: (Prefecture) -> Void
    
    // 画面が最初に表示される時に1回だけ呼ばれる
    func makeUIView(context: Context) -> JapanMapView {
        let mapView = JapanMapView()
        mapView.delegate = context.coordinator
        mapView.backgroundColor = .mapViewBackgroundBlue
        return mapView
    }
    
    // SwitUIの状態（state）が変わるたびに何度でも呼ばれる
    func updateUIView(_ uiView: JapanMapView, context: Context) {
        uiView.setVisitedPrefecture(visitedPrefectureNumbers)
        uiView.setPrefectureCounts(prefectureCounts)
    }
    
    // UIKitからSwiftUIへの通訳を作成
    func makeCoordinator() -> Coordinator {
        Coordinator(onPrefectureTap: onPrefectureTap)
    }
    
    // 通訳
    final class Coordinator: NSObject, JapanMapViewDelegate {
        let onPrefectureTap: (Prefecture) -> Void
        
        init(onPrefectureTap: @escaping (Prefecture) -> Void) {
            self.onPrefectureTap = onPrefectureTap
        }
        
        func pushListDetail(_ mapView: JapanMapView, didTap prefecture: Prefecture) {
            onPrefectureTap(prefecture)
        }
    }

}
