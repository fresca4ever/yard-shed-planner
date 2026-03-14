import Foundation

// Function to validate user input for dimensions
func validateInput(prompt: String) -> Double? {
    print(prompt)
    if let input = readLine(), let value = Double(input) {
        return value > 0 ? value : nil
    }
    return nil
}

// Function to calculate the area of the shed
func calculateArea(length: Double, width: Double) -> Double {
    return length * width
}

// Function to display summary statistics
func displaySummary(length: Double, width: Double, area: Double) {
    print("\n--- Shed Summary ---")
    print("Length: \(length) meters")
    print("Width: \(width) meters")
    print("Area: \(area) square meters")
}

// Main function to drive the program
func main() {
    // User input
    guard let length = validateInput(prompt: "Enter the length of the shed in meters:") else {
        print("Invalid length input.")
        return
    }

    guard let width = validateInput(prompt: "Enter the width of the shed in meters:") else {
        print("Invalid width input.")
        return
    }

    // Calculate area
    let area = calculateArea(length: length, width: width)

    // Show summary
    displaySummary(length: length, width: width, area: area)
}

// Run the program
main()