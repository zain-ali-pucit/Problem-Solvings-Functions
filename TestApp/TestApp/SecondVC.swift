//
//  SecondVC.swift
//  TestApp
//
//  Created by Zain Ali on 11/05/24.
//

import UIKit
import AVKit
import MediaPlayer

class SecondVC: UIViewController {
    
    var player: AVPlayer?
    private var playerLayer: AVPlayerLayer?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupPlayer()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
    }
    
    func setupPlayer() {
        guard let player = player else { return }

        // Set up AVPlayerLayer to display the video
        playerLayer = AVPlayerLayer(player: player)
        playerLayer?.frame = view.bounds
        playerLayer?.videoGravity = .resizeAspect
        playerLayer?.backgroundColor = UIColor.black.cgColor
        if let playerLayer = playerLayer {
            view.layer.addSublayer(playerLayer)
        }

        // Start playing the video
        player.play()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        player?.pause() // Pause if needed when screen is dismissed
    }
}
