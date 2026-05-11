class Post < ApplicationRecord
  validates :title, presence: true, length: { minimum: 5, maximum: 255 }
  validates :content, presence: true, length: { minimum: 10 }
  validates :author, presence: true
  validates :category, presence: true

  before_save :strip_whitespace

  private

  def strip_whitespace
    self.title = title.strip if title.present?
    self.author = author.strip if author.present?
    self.category = category.strip if category.present?
    self.content = content.strip if content.present?
  end
end
