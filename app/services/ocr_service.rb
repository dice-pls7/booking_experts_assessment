require "pdf/reader"
require "rtesseract"

class OcrService
  def initialize(document)
    @document = document
  end

  def call
    return unless @document.file.attached?

    extracted = extract_text
    @document.update!(extracted_text: extracted)
  end

  private

  def extract_text
    @document.file.open do |tempfile|
      case @document.file.content_type
      when "application/pdf"
        extract_from_pdf(tempfile.path)
      when /\Aimage\//
        extract_from_image(tempfile.path)
      else
        "Unsupported file type: #{@document.file.content_type}"
      end
    end
  end

  def extract_from_pdf(path)
    reader = PDF::Reader.new(path)
    text = reader.pages.map(&:text).join("\n\n")
    text.presence || "No text could be extracted from this PDF."
  rescue PDF::Reader::MalformedPDFError
    "Error: The PDF file appears to be malformed and could not be read."
  end

  def extract_from_image(path)
    result = RTesseract.new(path)
    text = result.to_s.strip
    text.presence || "No text could be extracted from this image."
  rescue StandardError => e
    "Error extracting text from image: #{e.message}"
  end
end
