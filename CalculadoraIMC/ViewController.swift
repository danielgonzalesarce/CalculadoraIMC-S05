import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var weightTextField: UITextField!
    
    @IBOutlet weak var heightTextField: UITextField!
    
    @IBOutlet weak var resultLabel: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        resultLabel.text="Introduce tu peso y tu altura"
    }


    @IBAction func CalcularResultado(_ sender: Any) {
        // 1. Obtener los valores de los cuadros de texto
        let weight = Double(weightTextField.text ?? "") ?? 0
        let height = Double(heightTextField.text ?? "") ?? 0

        // 2. Si el usuario no escribió nada o puso 0, mostrar error
        if weight == 0 || height == 0 {
            resultLabel.text = "Ingresa valores válidos."
            return
        }

        // 3. Calcular el IMC (Peso dividido entre altura al cuadrado)
        let bmi = weight / (height * height)

        // 4. Determinar el estado de salud
        var status = ""
        if bmi < 18.5 { status = "Bajo peso" }
        else if bmi < 24.9 { status = "Peso normal" }
        else if bmi < 29.9 { status = "Sobrepeso" }
        else { status = "Obesidad" }

        // 5. Mostrar el resultado final en el Label
        resultLabel.text = String(format: "IMC: %.2f - %@", bmi, status)
    }
}

