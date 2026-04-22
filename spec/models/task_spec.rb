require 'rails_helper'

RSpec.describe Task, type: :model do
  describe "Validation" do

    it "If the title is not entered, the task's validation is invalid" do
      task = Task.new(title: nil, description: "test", status: :todo, deadline: Time.current)
      expect(task).to be_invalid
      expect(task.errors.full_messages).to eq ["Title can't be blank"]
    end

    it "If status is not entered, task validation is invalid" do
      task = Task.new(title: "test", description: "test", status: nil, deadline: Time.current)
      expect(task).to be_invalid
      expect(task.errors.full_messages).to eq ["Status can't be blank"]
    end

    it "If a completion deadline has not been entered, the task Validation must be invalid." do
      task = Task.new(title: "test", description: "test", status: :todo, deadline: nil)
      expect(task).to be_invalid
      expect(task.errors.full_messages).to include "Deadline can't be blank"
    end

    it "The task Validation is invalid if the completion due date is a date in the past" do
      task = Task.new(title: "test", description: "test", status: :todo, deadline: Date.current - 1.day)
      expect(task).to be_invalid
      expect(task.errors.full_messages).to include "Deadline must start from today."
    end

    it "If the completion due date is today's date, the task Validation must be valid" do
      task = Task.new(title: "test", description: "test", status: :todo, deadline: Date.current)
      expect(task).to be_valid
    end

  end
end