import UIKit

class ViewController: UIViewController {
    
    // MARK: - Outlets
    
    @IBOutlet weak var moodSlider: UISlider!
    @IBOutlet weak var moodLabel: UILabel!
    @IBOutlet weak var datePicker: UIDatePicker!
    @IBOutlet weak var savedLabel: UILabel!
    
    
    
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Slider setup
        moodSlider.minimumValue = 0
        moodSlider.maximumValue = 100
        moodSlider.value = 50   // default in the middle
        
        // Initial label states
        updateMoodLabel()
        savedLabel.text = ""
    }
    
    // MARK: - Mood Logic
    
    func moodDescription(for value: Int) -> (text: String, emoji: String) {
        switch value {
        case 0...20:
            return ("Very Sad", "😢")
        case 21...40:
            return ("Sad", "🙁")
        case 41...60:
            return ("Neutral", "😐")
        case 61...80:
            return ("Happy", "🙂")
        default: // 81...100
            return ("Very Happy", "😄")
        }
    }
    
    func updateMoodLabel() {
        let intValue = Int(moodSlider.value)
        let mood = moodDescription(for: intValue)
        moodLabel.text = "\(mood.text) \(mood.emoji)"
    }
    
    // MARK: - Actions
    
    @IBAction func sliderChanged(_ sender: UISlider) {
        updateMoodLabel()
    }
    
    
    
    @IBAction func saveMoodTapped(_ sender: UIButton) {
        let intValue = Int(moodSlider.value)
        let mood = moodDescription(for: intValue)
        
        // Format the date like "May 30"
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM d"
        let dateString = formatter.string(from: datePicker.date)
        
        savedLabel.text = "On \(dateString), you felt \(mood.emoji)"
    }
}


