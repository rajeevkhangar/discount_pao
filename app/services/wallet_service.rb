# frozen_string_literal: true

class WalletService
  class InsufficientBalanceError < StandardError; end

  def self.credit_cashback!(cashback_transaction)
    wallet = cashback_transaction.user.wallet
    amount = cashback_transaction.cashback_amount

    wallet.with_lock do
      wallet.balance += amount
      wallet.total_earned += amount
      wallet.save!

      WalletTransaction.create!(
        user: cashback_transaction.user,
        wallet: wallet,
        amount: amount,
        transaction_type: :credit,
        status: :confirmed,
        reference: cashback_transaction,
        description: "Cashback from #{cashback_transaction.store.name}",
        balance_after: wallet.balance
      )
    end
  end

  def self.debit_withdrawal!(withdrawal)
    wallet = withdrawal.user.wallet
    amount = withdrawal.amount

    wallet.with_lock do
      raise InsufficientBalanceError if amount > wallet.available_balance

      wallet.balance -= amount
      wallet.total_withdrawn += amount
      wallet.save!

      WalletTransaction.create!(
        user: withdrawal.user,
        wallet: wallet,
        amount: amount,
        transaction_type: :debit,
        status: :confirmed,
        reference: withdrawal,
        description: "Withdrawal via #{withdrawal.payment_method}",
        balance_after: wallet.balance
      )
    end
  end
end
