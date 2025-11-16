FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "user#{n}@example.com" }
    password { "password" }
    role { :viewer }

    trait :admin do
      role { :admin }
    end

    trait :viewer do
      role { :viewer }
    end
  end
end
