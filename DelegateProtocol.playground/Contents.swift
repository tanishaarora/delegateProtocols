import UIKit

//Define a protocol

@MainActor
protocol DataDelegateProtocol : AnyObject{
    func didImportData(data: [String])
    func importDidFail(withError error: Error)
}

//Create delegate class
class DataImporter{
    weak var delegate: DataDelegateProtocol?
    
    func importData(from filePath: String){
        DispatchQueue.global().async{
            let success = Bool.random()
            if success {
                let data = ["Item 1", "Item 2", "Item3"]
                DispatchQueue.main.async{
                    self.delegate?.didImportData(data: data)
                }
            }else{
                let error = NSError(domain: "ImportError", code: 123, userInfo: [NSLocalizedDescriptionKey : "Failed to import data"])
                DispatchQueue.main.async{
                    self.delegate?.importDidFail(withError: error)
                }
            }
        }
        
    }
}


//Implement protocol in delegate class

class ViewController: UIViewController, DataDelegateProtocol {
    
    
    let dataImported = DataImporter()

    override func viewDidLoad(){
        super.viewDidLoad()
        dataImported.delegate = self   //set the delegate
        dataImported.importData(from: "path/to/data.txt")
    }
    
    func didImportData(data: [String]) {
        print("Data imported successfully: \(data)")
    }
    
    func importDidFail(withError error: Error) {
        print("Data import failed: \(error.localizedDescription)")
    }
}
