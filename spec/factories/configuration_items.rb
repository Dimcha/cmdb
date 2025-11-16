FactoryBot.define do
  factory :configuration_item do
    sequence(:name) { |n| "ci-#{n}" }
    kind   { :server }
    status { :active }
    env    { :production }
  end
end
