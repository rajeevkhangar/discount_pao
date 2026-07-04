# frozen_string_literal: true

class CashbackTransactionSerializer < ActiveModel::Serializer
  attributes :id, :external_order_id, :order_amount, :cashback_amount, :status,
             :purchase_date, :confirmed_at, :store_id, :created_at

  belongs_to :store, serializer: StoreSerializer
end
