# frozen_string_literal: true

# we can introduce a new endppoint for managers in order to observe all logs.
# in config/routes we need to set a new endpoint as well.
#
module Api
  module V1
    class AuditLogsController < BaseController
      AUDITABLE_ACTIONS = [] # do not audit this controller itself

      # GET /api/v1/audit_logs
      def index
        authorize_audit_access! # or we can use Pundit or CanCanCan

        # current_company will be loaded in a helper as current_user is loaded
        logs = AuditLog.where(company_id: current_company.id)
        logs = logs.where(status: params[:status]) if params[:status].present?
        logs = logs.where(entity_type: params[:entity_type]) if params[:entity_type].present?
        logs = logs.where("action ILIKE ?", "%#{params[:action_name]}%") if params[:action_name].present?

        add_pagination_headers(logs)

        render json: logs.order(created_at: :desc).page(params[:page] || 1)
          .per(params[:per_page] || 20)
      end

      private

      def authorize_audit_access!
        unless current_user&.manager?
          render json: { message: "You shall not pass", code: :forbidden }, status: :forbidden
        end
      end
    end
  end
end
