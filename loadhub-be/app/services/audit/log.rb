# frozen_string_literal: true

module Audit
  class Log
    def self.call(action:, entity: nil, status:, errors: nil, metadata: {}, user:, company:)
      AuditLog.create!(
        action: action,
        entity_type: entity&.class&.name,
        entity_id: entity&.id,
        status: status,
        errors: errors,
        metadata: metadata,
        user: user,
        company: company
      )
    end
  end
end
