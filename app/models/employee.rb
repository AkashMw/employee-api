class Employee < ApplicationRecord
    validates :full_name, :job_title, :country, :salary, presence: true
    def deduction
        gross_salary = salary
        if country.downcase == "india"
            gross_salary * 0.1
        elsif country.downcase == "usa"
            gross_salary * 0.12
        else
            0
        end
    end

    def net_salary
        salary - deduction
    end
end
