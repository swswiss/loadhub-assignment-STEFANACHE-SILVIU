# frozen_string_literal: true

module Api
  module V1
    class BaseController < ActionController::API
      include ApiErrorHandling
      include Pundit::Authorization

      around_action :audit_request

      protected

      def add_pagination_headers(collection)
        response.headers['X-Total'] = collection.size
        response.headers['X-Page'] = params[:page].to_i
        response.headers['X-Per-Page'] = params[:per_page].to_i
      end

      private

      def audit_request
        yield
        audit_success if auditable_action?
      rescue => e
        audit_failure(e) if auditable_action?
        raise
      end

      def audit_success
        Audit::Log.call(
          action: audit_action_name,
          entity: audit_entity,
          status: :success,
          user: current_user,
          company: current_company,
          metadata: request_metadata,
        )
      end

      def audit_failure(exception)
        Audit::Log.call(
          action: audit_action_name,
          entity: audit_entity,
          status: :failure,
          errors: { message: exception.message },
          user: current_user,
          company: current_company,
          metadata: request_metadata,
        )
      end

      def request_metadata
        {
          path: request.path,
          method: request.method,
          params: request.filtered_parameters.except('controller', 'action'),
        }
      end

      # We can override
      def auditable_action?
        false
      end

      def audit_action_name
        "#{controller_name}.#{action_name}"
      end

      def audit_entity
        nil
      end

      def current_user
        @current_user ||= User.find_by(id: session[:user_id])
      end

      def current_company
        current_user&.company
      end

    end
  end
end
