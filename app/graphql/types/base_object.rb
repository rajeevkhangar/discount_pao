# frozen_string_literal: true

module Types
  class BaseObject < GraphQL::Schema::Object
  end

  class BaseArgument < GraphQL::Schema::Argument
  end

  class BaseField < GraphQL::Schema::Field
  end

  class BaseInputObject < GraphQL::Schema::InputObject
    argument_class BaseArgument
  end

  class BaseEnum < GraphQL::Schema::Enum
  end
end
