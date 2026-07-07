class Api::V1::CustomerPurchasesController < ApplicationController
  def create
    customer = Customer.find_by(customer_token: webhook_params[:customer_token])

    if customer.present?
      ProcessOrderWebhookJob.perform_later(customer.id, webhook_params[:items])
        render json: { message: "Successful" }, status: :accepted
    else
        render json: { message: "Failure" }, status: :unprocessable_entity
    end
  end

  private

  def webhook_params
    params.require(:order_webhook).permit(:customer_token, items: [ :transactional_id, :product_name, :price_cents, :sku ])
  end
end
