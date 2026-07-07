require "rails_helper"

RSpec.describe ProcessOrderWebhookJob, type: :job do
    let!(:customer) {Customer.create(customer_token: "token-123", name: "Customer")}
    let(:items) do
        [
        {
            transactional_id: "txn-1",
            product_name: "Some Thing",
            price_cents: 1000,
            sku: "SKU3445"
        }
        ]
    end
    let(:item2) do
        [
        {
            transactional_id: "txn-1",
            product_name: "Updated Thing",
            price_cents: 1500,
            sku: "NEW123"
        }
  ]
    end

    it "creates a new purchase when it doesn't exist" do
       expect {described_class.perform_now(customer.id, items)}.to change(customer.purchases, :count).by(1)

       purchase = customer.purchases.find_by(transactional_id: "txn-1")

       expect(purchase.transactional_id).to eq("txn-1")
       expect(customer.customer_token).to_not be_nil

    end

    it "updates an existing purchase" do
        expect {described_class.perform_now(customer.id, item2)}.not_to change(customer.purchases, :count)

        purchase = customer.purchases.find_by(transactional_id: "txn-1")
        
        expect(item2.transactional_id).to eq("txn-1")
        expect(item2.product_name).to eq("Updated Thing")
        expect(item2.price_cents).to eq(1500)
    end
end