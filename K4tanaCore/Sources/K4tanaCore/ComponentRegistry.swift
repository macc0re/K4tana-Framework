import Foundation

public struct ComponentRegistry {
    private var records: [ResearchComponent: ComponentRecord]

    public init(records: [ComponentRecord] = ResearchComponent.allCases.map {
        ComponentRecord(component: $0)
    }) {
        self.records = Dictionary(uniqueKeysWithValues: records.map { ($0.component, $0) })
    }

    public func record(for component: ResearchComponent) -> ComponentRecord {
        records[component] ?? ComponentRecord(component: component)
    }

    public var allRecords: [ComponentRecord] {
        ResearchComponent.allCases.map { record(for: $0) }
    }

    public mutating func update(_ record: ComponentRecord) {
        records[record.component] = record
    }
}
