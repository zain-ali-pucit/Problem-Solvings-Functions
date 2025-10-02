//
//  ViewController.swift
//  TestApp
//
//  Created by Zain Ali on 11/05/24.
//

import UIKit
import AVKit
import MediaPlayer

class ViewController: UIViewController {
    
    var player: AVPlayer?
    var playerItem: AVPlayerItem?
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupPlayer()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
    }
    
    @IBAction func next()
    {
        let secondVC = self.storyboard?.instantiateViewController(withIdentifier: "SecondVC") as! SecondVC
        secondVC.player = player
        self.navigationController?.pushViewController(secondVC, animated: true)
    }
    
    func setupPlayer() {
        if let videoURL = URL(string: "https://player.vimeo.com/external/683336142.m3u8?s=fbc05465d79ff781ec5e9484747e7b4af75510e8") {
            playerItem = AVPlayerItem(url: videoURL)
            player = AVPlayer(playerItem: playerItem)
            player?.automaticallyWaitsToMinimizeStalling = false
            player?.playImmediately(atRate: 0)
        } else {
            print("Video file not found.")
        }
    }
}
