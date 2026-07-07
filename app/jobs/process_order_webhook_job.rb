class ProcessOrderWebhookJob < ApplicationJob
  queue_as :default

  limits_concurrency to: 1, key: ->(customer_id, _items) { "process_customer_order_#{customer_id}" }, duration: 5.minutes

  retry_on StandardError, attempts: 2,  wait: 1.minutes

  def perform(customer_id, items)
    customer = Customer.find(customer_id)

    items.each do |order|
      item_hash = order.with_indifferent_access
      item = customer.purchases.find_or_initialize_by(transactional_id: item_hash[:transactional_id])
      item.assign_attributes(
        product_name: item_hash[:product_name],
        price_cents: item_hash[:price_cents],
        sku: item_hash[:sku]
      )
      if item.new_record? || item.changed?
        item.save!
      end
    end
  end
end
