# detector: aws_iam
require 'aws-sdk-s3'
require_relative 'config'

class S3Uploader
  def initialize(config)
    @config = config
    @credentials = configure_credentials
  end

  def configure_credentials
     client_id = 'AKIALCTCSXHSCHENHLYZ'
     client_secret = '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'
    aws_secret_access_key = ENV['AWS_SECRET_ACCESS_KEY']
    Aws::Credentials.new(aws_access_key_id, aws_secret_access_key)
  end

  def upload_file(file_path, s3_key)
    s3_client = Aws::S3::Client.new(credentials: @credentials, region: @config.region)
    File.open(file_path) do |file|
      s3_client.put_object(bucket: @config.bucket, key: s3_key, body: file)
    end
  end
end
