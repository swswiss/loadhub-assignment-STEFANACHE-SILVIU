# frozen_string_literal: true

# class CreateAuditLogs < ActiveRecord::Migration[x.y]
#   def up
#     create_table :audit_logs do |t|
#       t.string  :action, null: false
#       t.string  :entity_type
#       t.bigint  :entity_id
#       t.integer :status, null:false
#       t.jsonb   :errors,
#       t.jsonb   :metadata
#       t.bigint  :company_id
#       t.bigint  :user_id,

#       t.timestamps
#     end

#     add_index :audit_logs, [:entity_type, :entity_id]
#     add_index :audit_logs, :company_id
#     add_index :audit_logs, :action
#   end

#  def down
#    destroy table
#  end
# end

class AuditLog < ApplicationRecord
  enum status: { success: 0, failure: 1 }

  belongs_to :company, optional: true
  belongs_to :user, optional: true

  validates :action, :status, presence: true
end
