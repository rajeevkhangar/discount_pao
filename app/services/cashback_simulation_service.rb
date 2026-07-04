# frozen_string_literal: true

class CashbackSimulationService
  def self.simulate_purchase!(click:, order_amount:)
    store = click.store
    offer = click.offer
    rate = offer&.cashback_percentage || store.cashback_rate
    cashback_amount = (order_amount * rate / 100.0).round(2)

    transaction = CashbackTransaction.create!(
      user: click.user,
      store: store,
      click: click,
      external_order_id: "DEMO-#{SecureRandom.hex(6).upcase}",
      order_amount: order_amount,
      cashback_amount: cashback_amount,
      status: :pending,
      purchase_date: Time.current
    )

    click.user.wallet.with_lock do
      wallet = click.user.wallet
      wallet.pending_balance += cashback_amount
      wallet.save!
    end

    transaction
  end

  def self.confirm_purchase!(cashback_transaction)
    return false unless cashback_transaction.pending?

    cashback_transaction.transaction do
      wallet = cashback_transaction.user.wallet
      wallet.with_lock do
        wallet.pending_balance -= cashback_transaction.cashback_amount if wallet.pending_balance >= cashback_transaction.cashback_amount
        wallet.save!
      end

      cashback_transaction.confirm!
      ReferralService.confirm_signup_bonus!(cashback_transaction.user)
      ReferralService.credit_referral_commission!(cashback_transaction)
    end
    true
  end
end
