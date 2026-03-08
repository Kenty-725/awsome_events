class StatusController < ApplicationController
  skip_before_action :authenticate

  def index
    render json: { status: "ok" }
  end
end
