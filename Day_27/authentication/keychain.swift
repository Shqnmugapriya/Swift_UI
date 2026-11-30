import Foundation
import Security

enum Day27KeychainError: Error {
    case status(OSStatus)
    case invalidData
}

struct Day27Keychain {

    private var query: [String: Any] {
        [
            kSecClass as String:
                kSecClassGenericPassword,

            kSecAttrService as String:
                "com.learning.day27.demo",

            kSecAttrAccount as String:
                "session-token"
        ]
    }

    // Save or update token

    func save(_ token: String) throws {
        let data = Data(token.utf8)

        var item = query

        item[kSecValueData as String] = data

        item[kSecAttrAccessible as String] =
            kSecAttrAccessibleWhenUnlockedThisDeviceOnly

        let status = SecItemAdd(
            item as CFDictionary, nil
        )

        if status == errSecDuplicateItem {

            let update = [
                kSecValueData as String: data
            ]

            let updated = SecItemUpdate(
                query as CFDictionary,
                update as CFDictionary
            )

            guard updated == errSecSuccess else {
                throw Day27KeychainError.status(updated)
            }

        } else if status != errSecSuccess {

            throw Day27KeychainError.status(status)
        }
    }

    // Retrieve token

    func read() throws -> String? {
        var request = query

        request[kSecReturnData as String] = true

        request[kSecMatchLimit as String] =
            kSecMatchLimitOne

        var result: CFTypeRef?

        let status = SecItemCopyMatching(
            request as CFDictionary,
            &result
        )

        if status == errSecItemNotFound {
            return nil
        }

        guard status == errSecSuccess else {
            throw Day27KeychainError.status(status)
        }

        guard let data = result as? Data,
              let token = String(
                data: data, encoding: .utf8
              )
        else {
            throw Day27KeychainError.invalidData
        }

        return token
    }

    // Delete token

    func delete() throws {
        let status = SecItemDelete(
            query as CFDictionary
        )

        guard status == errSecSuccess ||
              status == errSecItemNotFound
        else {
            throw Day27KeychainError.status(status)
        }
    }
}