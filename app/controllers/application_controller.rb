class ApplicationController < ActionController::Base
  include ActionView::Helpers::DateHelper

  # Security headers
  before_action :set_security_headers

  protected

  def set_security_headers
    # Prevent XSS attacks
    response.set_header('X-Content-Type-Options', 'nosniff')
    response.set_header('X-Frame-Options', 'SAMEORIGIN')
    response.set_header('X-XSS-Protection', '1; mode=block')
  end
end
