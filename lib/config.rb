require 'yaml'

class Config
  attr_reader :bucket, :region, :timeout, :max_retries

  def initialize(config_file = 'config.yml')
    if File.exist?(config_file)
      load_from_file(config_file)
    else
      set_defaults
    end
  end

  private

  def load_from_file(file)
    data = YAML.load_file(file)
    @bucket = data['s3']['bucket']
    @region = data['s3']['region'] || 'us-east-1'
    @timeout = data['s3']['timeout'] || 30
    @max_retries = data['s3']['max_retries'] || 3
  end

  def set_defaults
    @bucket = ENV['S3_BUCKET'] || 'default-bucket'
    @region = ENV['AWS_REGION'] || 'us-east-1'
    @timeout = 30
    @max_retries = 3
  end
end
