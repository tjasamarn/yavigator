import Foundation

enum SupabaseServiceError: Error {
    case badResponse
}

struct SupabaseService {
    func fetchOpportunities() async throws -> [Opportunity] {
        var components = URLComponents(
            url: Config.supabaseURL.appendingPathComponent("rest/v1/opportunities"),
            resolvingAgainstBaseURL: false
        )!
        components.queryItems = [
            URLQueryItem(name: "select", value: "*"),
            URLQueryItem(name: "order", value: "deadline.asc.nullslast"),
        ]

        var request = URLRequest(url: components.url!)
        request.setValue(Config.supabaseAnonKey, forHTTPHeaderField: "apikey")
        request.setValue("Bearer \(Config.supabaseAnonKey)", forHTTPHeaderField: "Authorization")

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse, 200..<300 ~= http.statusCode else {
            throw SupabaseServiceError.badResponse
        }

        let decoder = JSONDecoder()
        return try decoder.decode([Opportunity].self, from: data)
    }
}
