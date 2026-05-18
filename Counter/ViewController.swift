//
//  ViewController.swift
//  Counter
//
//  Created by Капитонов Константин on 18.05.2026.
//

import UIKit

class ViewController: UIViewController {
	private var counter: Int = 0 {
		didSet {
			counterLabel.text = "Значение счётчика: \(counter)"
		}
	}
	
	private var log: [String] = ["История изменений:"]

	@IBAction func clearButton() {
		counter = 0
		appendLog("значение сброшено")
	}
	
	@IBAction func incrementButtonDidPressed() {
		counter += 1
		appendLog("значение изменено на +1")
	}
	
	@IBAction func decrementButtonDidPressed() {
		if counter == 0 {
			appendLog("попытка уменьшить значение счётчика ниже 0")
		} else {
			counter -= 1
			appendLog("значение изменено на -1")
		}
	}
	
	@IBOutlet weak var counterLabel: UILabel!
	
	@IBOutlet weak var logTextView: UITextView!
	
	private func currentDate() -> String {
		let formatter = DateFormatter()
		formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
		return formatter.string(from: Date())
	}
	

	private func appendLog(_ message: String) {
		let formatted = "[\(currentDate())]: \(message)"
		log.append(formatted)
		logTextView.text = log.joined(separator: "\n")
	}
	
	override func viewDidLoad() {
		super.viewDidLoad()
	}
}

