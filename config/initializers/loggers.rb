# config/initializers/loggers.rb
whatsapp_log_path = Rails.root.join("log/whatsapp_service.log")

logger = ActiveSupport::Logger.new(whatsapp_log_path)
logger.formatter = Logger::Formatter.new

WHATSAPP_LOGGER = ActiveSupport::TaggedLogging.new(logger)
