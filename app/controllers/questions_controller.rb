class QuestionsController < ApplicationController
  def ask
  end

  def answer
    # 1. Get the question, defaulting to "" if nil, and .strip to remove leading/trailing spaces.
    @question = (params[:question] || "").strip

    normalized_question = @question.downcase
    # First Condition: Exact match (case-insensitive)
    if normalized_question == "i am going to work"
      @answer = "Great!"

    elsif normalized_question.end_with?("?")
      # Second Condition: Ends with '?' (after stripping spaces)
      @answer = "Silly question, get dressed and go to work!"

    else
      # Default Answer
      @answer = "I don't care, get dressed and go to work!"
    end

  end
end
