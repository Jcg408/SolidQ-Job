require "rails_helper"

RSpec.describe "Api::V1::CustomerPurchases", type: :request do
    describe "POST /api/v1/webhook/orders" do
        let(:customer) { Customer.create(customer_token: "token-123", name: "Customer") }
        let(:record) do
            {
                order_webhook: {
                    customer_token: customer.customer_token,
                    items: [
                        {
                            transactional_id: "trans-123",
                            product_name: "Some Thing",
                            price_cents: 2000,
                            sku: "SKU4565"
                        }
                    ]
                }
            }
        end
        it 'sets the job and returns accepted' do
            expect {
                post api_v1_order_webhook_path, params: record, as: :json
            }.to have_enqueued_job(ProcessOrderWebhookJob).with(customer.id, record[:order_webhook][:items])
            expect(response).to have_http_status(:accepted)
            expect(response.parsed_body).to include("message" => "Successful")
        end
    end
end
