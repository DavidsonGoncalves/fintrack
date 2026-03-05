class Item < ApplicationRecord
  belongs_to :account
  require 'securerandom'
  before_create :set_uuid



  private
  def set_uuid
    if self.uuid.nil?
      self.uuid = SecureRandom.uuid
    end
  end

end
