//
//  ViewController.swift
//  EggTimer
//
//  Created by Angela Yu on 08/07/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit
import AVFoundation

class ViewController: UIViewController {
    var player: AVAudioPlayer!
    @IBOutlet weak var barBrograss: UIProgressView!
    @IBOutlet weak var Label: UILabel!
    let eggTimes : [String : Int] = [ "Soft" : 6, "Medium" : 300 , "Hard" : 600 ]
    
    var timer = Timer()
    var totalTime = 0
    var secondsPassed = 0
    
    @IBAction func hardnessSelected(_ sender: UIButton) {
        
        
        timer.invalidate()
        
        var hardness = sender.currentTitle!
        totalTime = eggTimes[hardness]!
        barBrograss.progress = 0.0
        secondsPassed = 0
        Label.text = hardness
        
        timer =  Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(updateCounter), userInfo: nil, repeats: true)
        
        
    }
    @objc func updateCounter() {
        
        if secondsPassed < totalTime {
            secondsPassed += 1
            barBrograss.progress = Float (secondsPassed) / Float (totalTime)
            Label.text = String(secondsPassed)
        }else{
            
            timer.invalidate()
            Label.text = "Done!"
            let url = Bundle.main.url(forResource: "alarm_sound", withExtension: "mp3")
            player = try! AVAudioPlayer(contentsOf: url!)
            player.play()
            
            
        }
    }
    
}
