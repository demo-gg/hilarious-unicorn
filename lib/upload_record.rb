require 'time'

class UploadRecord
  attr_accessor :file_name, :s3_key, :size_bytes, :uploaded_at, :status

  def initialize(file_name, s3_key)
    @file_name = file_name
    @s3_key = s3_key
    @size_bytes = 0
    @uploaded_at = nil
    @status = 'pending'
  end

  def mark_complete
    @uploaded_at = Time.now.utc
    @status = 'completed'
  end

  def to_hash
    {
      file_name: @file_name,
      s3_key: @s3_key,
      size_bytes: @size_bytes,
      uploaded_at: @uploaded_at,
      status: @status
    }
  end
end
