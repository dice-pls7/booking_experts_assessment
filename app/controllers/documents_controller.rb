class DocumentsController < ApplicationController
  def index
    @documents = Document.all.order(created_at: :desc)
  end

  def show
    @document = Document.find(params[:id])
  end

  def new
    @document = Document.new
  end

  def create
    @document = Document.new(document_params)

    if @document.save
      redirect_to @document, notice: "Document was successfully uploaded."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def process_document
    @document = Document.find(params[:id])
    OcrService.new(@document).call
    redirect_to @document, notice: "Document has been processed."
  end

  private

  def document_params
    params.require(:document).permit(:title, :file)
  end
end
