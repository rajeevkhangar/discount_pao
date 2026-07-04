# frozen_string_literal: true

class ReferralService
  REFERRAL_COMMISSION_RATE = 0.10
  SIGNUP_BONUS = 30.0
  MIN_WITHDRAWAL_AMOUNT = 250.0

  def self.grant_signup_bonus!(user)
    wallet = user.wallet
    return if wallet.wallet_transactions.exists?(description: "Signup bonus")

    wallet.with_lock do
      wallet.pending_balance += SIGNUP_BONUS
      wallet.save!

      WalletTransaction.create!(
        user: user,
        wallet: wallet,
        amount: SIGNUP_BONUS,
        transaction_type: :credit,
        status: :pending,
        description: "Signup bonus",
        balance_after: wallet.balance
      )
    end
  end

  def self.confirm_signup_bonus!(user)
    wallet = user.wallet
    bonus_tx = wallet.wallet_transactions.pending.find_by(description: "Signup bonus")
    return unless bonus_tx

    wallet.with_lock do
      wallet.pending_balance -= bonus_tx.amount
      wallet.balance += bonus_tx.amount
      wallet.total_earned += bonus_tx.amount
      wallet.save!
      bonus_tx.update!(status: :confirmed, balance_after: wallet.balance)
    end
  end

  def self.credit_referral_commission!(cashback_transaction)
    user = cashback_transaction.user
    referrer = user.referrer
    return unless referrer

    commission = (cashback_transaction.cashback_amount * REFERRAL_COMMISSION_RATE).round(2)
    return if commission <= 0

    wallet = referrer.wallet
    wallet.with_lock do
      wallet.balance += commission
      wallet.total_earned += commission
      wallet.save!

      WalletTransaction.create!(
        user: referrer,
        wallet: wallet,
        amount: commission,
        transaction_type: :credit,
        status: :confirmed,
        reference: cashback_transaction,
        description: "Referral bonus from #{user.full_name}",
        balance_after: wallet.balance
      )
    end
  end

  def self.stats_for(user)
    referrals = user.referrals
    referral_earnings = user.wallet_transactions.credit
                            .where("description LIKE ?", "Referral bonus%")
                            .sum(:amount)

    {
      referral_code: user.referral_code,
      referral_link: "#{ENV.fetch('FRONTEND_URL', 'http://localhost:3001')}/register?ref=#{user.referral_code}",
      total_referrals: referrals.count,
      referral_earnings: referral_earnings,
      commission_rate: "#{(REFERRAL_COMMISSION_RATE * 100).to_i}%"
    }
  end
end
