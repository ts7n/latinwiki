# frozen_string_literal: true

class ImagesController < ApplicationController
  ALLOWED_TYPES = %w[image/jpeg image/png image/gif image/webp image/svg+xml].freeze
  MAX_SIZE = 10.megabytes

  def create
    unless current_user
      return render json: { error: "Sign in required" }, status: :unauthorized
    end

    file = params[:file]
    unless file.is_a?(ActionDispatch::Http::UploadedFile)
      return render json: { error: "No file provided" }, status: :unprocessable_entity
    end
    unless ALLOWED_TYPES.include?(file.content_type)
      return render json: { error: "Unsupported image type" }, status: :unprocessable_entity
    end
    if file.size > MAX_SIZE
      return render json: { error: "File too large (max 10 MB)" }, status: :unprocessable_entity
    end

    blob = ActiveStorage::Blob.create_and_upload!(
      io: file,
      filename: file.original_filename,
      content_type: file.content_type
    )

    render json: { url: url_for(blob) }
  end
end
