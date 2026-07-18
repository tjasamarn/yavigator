import Foundation

enum Config {
    static let supabaseURL: URL = {
        guard let string = Bundle.main.object(forInfoDictionaryKey: "SUPABASE_URL") as? String,
              let url = URL(string: string), string != "$(SUPABASE_URL)" else {
            fatalError("Missing SUPABASE_URL. Copy Config/Secrets.xcconfig.example to Secrets.xcconfig and fill in your project values.")
        }
        return url
    }()

    static let supabaseAnonKey: String = {
        guard let key = Bundle.main.object(forInfoDictionaryKey: "SUPABASE_ANON_KEY") as? String,
              key != "$(SUPABASE_ANON_KEY)" else {
            fatalError("Missing SUPABASE_ANON_KEY. Copy Config/Secrets.xcconfig.example to Secrets.xcconfig and fill in your project values.")
        }
        return key
    }()
}
