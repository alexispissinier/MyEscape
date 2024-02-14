//
//  NetworkService.swift
//
//  Created by Kshitij on 11/02/24.
//

import Apollo
import Foundation
import ApolloAPI
import MyEscapeAPI

final class NetworkService {
    
    static let shared = NetworkService()
    
    private(set) var apollo : ApolloClient = {
        let endpointURL = URL(string: "https://api.dev.myescapegame.fr/graph")!
        let store = ApolloStore()
        let interceptorProvider = NetworkInterceptorsProvider(
            interceptors: [TokenInterceptor(token: "aada2cd75643490980a5e64827ed35ab")],
            store: store
        )
        let networkTransport = RequestChainNetworkTransport(
            interceptorProvider: interceptorProvider, endpointURL: endpointURL
        )
        return ApolloClient(networkTransport: networkTransport, store: store)
        

    }()// = ApolloClient(url: URL(string: "https://api.dev.myescapegame.fr/graph")!)
    
    private init() { }
    
    
}
class TokenInterceptor: ApolloInterceptor {
    var id: String = "1"
    
    
    let token: String?
    
    init(token: String) {
        self.token = token
    }
    
    func interceptAsync<Operation>(
        chain: RequestChain,
        request: HTTPRequest<Operation>,
        response: HTTPResponse<Operation>?,
        completion: @escaping (Result<GraphQLResult<Operation.Data>, Error>) -> Void) where Operation : GraphQLOperation {
            request.addHeader(name: "Ocp-Apim-Subscription-Key", value: "aada2cd75643490980a5e64827ed35ab")
            print(request.additionalHeaders)
            chain.proceedAsync(request: request, response: response, completion: completion)
    }
    
}

class NetworkInterceptorsProvider: DefaultInterceptorProvider {
    
    let interceptors: [ApolloInterceptor]
    
    init(interceptors: [ApolloInterceptor], store: ApolloStore) {
        self.interceptors = interceptors
        super.init(store: store)
    }
    
    override func interceptors<Operation>(for operation: Operation) -> [ApolloInterceptor] where Operation : GraphQLOperation {
        var interceptors = super.interceptors(for: operation)
        self.interceptors.forEach { interceptor in
            interceptors.insert(interceptor, at: 0)
        }
        return interceptors
    }
}
