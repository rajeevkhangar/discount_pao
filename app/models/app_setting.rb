# frozen_string_literal: true

class AppSetting < ApplicationRecord
  validates :key, presence: true, uniqueness: true

  def self.get(key, default = nil)
    find_by(key: key)&.typed_value || default
  end

  def self.set(key, value, value_type: "string", description: nil)
    setting = find_or_initialize_by(key: key)
    setting.value = value.to_s
    setting.value_type = value_type
    setting.description = description if description
    setting.save!
    setting
  end

  def typed_value
    case value_type
    when "integer" then value.to_i
    when "float" then value.to_f
    when "boolean" then ActiveModel::Type::Boolean.new.cast(value)
    else value
    end
  end
end
