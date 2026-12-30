import Foundation

public enum ResearchComponent: String, CaseIterable, Identifiable, Codable {
    case darkSword = "DarkSword"
    case terminus = "Terminus"

    public var id: String { rawValue }
}

public enum ResearchStatus: String, CaseIterable, Codable {
    case notTested = "Not Tested"
    case experimental = "Experimental"
    case verified = "Verified"
    case unsupported = "Unsupported"
}

public struct EnvironmentProfile: Codable, Equatable {
    public let deviceModel: String
    public let operatingSystem: String
    public let build: String?

    public init(deviceModel: String, operatingSystem: String, build: String? = nil) {
        self.deviceModel = deviceModel
        self.operatingSystem = operatingSystem
        self.build = build
    }
}

public struct ComponentRecord: Identifiable, Codable, Equatable {
    public let component: ResearchComponent
    public var version: String
    public var status: ResearchStatus
    public var notes: String

    public var id: String { component.rawValue }

    public init(
        component: ResearchComponent,
        version: String = "Unknown",
        status: ResearchStatus = .notTested,
        notes: String = ""
    ) {
        self.component = component
        self.version = version
        self.status = status
        self.notes = notes
    }
}

public struct EvidenceRecord: Identifiable, Codable, Equatable {
    public let id: UUID
    public let date: Date
    public let component: ResearchComponent
    public let environment: EnvironmentProfile
    public let outcome: ResearchStatus
    public let summary: String

    public init(
        id: UUID = UUID(),
        date: Date = .now,
        component: ResearchComponent,
        environment: EnvironmentProfile,
        outcome: ResearchStatus,
        summary: String
    ) {
        self.id = id
        self.date = date
        self.component = component
        self.environment = environment
        self.outcome = outcome
        self.summary = summary
    }
}
