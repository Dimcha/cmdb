FactoryBot.define do
  factory :relationship do
    association :source, factory: :configuration_item
    association :target, factory: :configuration_item
  end
end
