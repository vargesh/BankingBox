import Foundation
import Alamofire

protocol HTTPClientProtocol: Sendable {
    func data(from url: URL) async throws -> (Data, HTTPURLResponse)
}

struct AlamofireHTTPClient: HTTPClientProtocol {

    func data(from url: URL) async throws -> (Data, HTTPURLResponse) {

        let headers: HTTPHeaders = [
            "Accept": "application/json"
        ]

        do {
            let response = await AF.request(
                url,
                method: .get,
                headers: headers
            )
            .validate(statusCode: 200..<300)
            .serializingData()
            .response

            switch response.result {
            case .success(let data):
                guard let httpResponse = response.response else {
                    throw NetworkError.invalidResponse
                }

                return (data, httpResponse)

            case .failure(let error):
                if let statusCode = response.response?.statusCode {
                    throw NetworkError.unacceptableStatusCode(statusCode)
                }

                throw NetworkError.transportFailure(error.localizedDescription)
            }
        }
    }
}
