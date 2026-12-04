require_relative 'uploader'
require_relative 'config'
require_relative 'upload_record'

class S3UploaderApp
  def initialize
    @config = Config.new
    @uploader = S3Uploader.new(@config)
    @records = []
  end

  def process_file(file_path)
    return false unless File.exist?(file_path)

    file_name = File.basename(file_path)
    s3_key = "uploads/#{Time.now.utc.to_i}/#{file_name}"
    record = UploadRecord.new(file_name, s3_key)

    @uploader.upload_file(file_path, s3_key)
    record.mark_complete
    @records << record

    puts "Successfully uploaded #{file_name} to s3://#{@config.bucket}/#{s3_key}"
    true
  end

  def list_uploads
    @records.each { |r| puts r.to_hash }
  end
end
