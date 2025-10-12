class LinksController < ApplicationController
  before_action :authenticate_user!

  def new
    @link = Link.new
  end

  def create
    @link = Link.new(link_params)
    if @link.save
      redirect_to @link, notice: "Link encurtado com sucesso!"
    else
      render :new
    end
  end

  def show
    @link = Link.find(params[:id])
  end

  def redirect
    link = Link.find_by(short_code: params[:short_code])
    if link
      redirect_to link.original_url, allow_other_host: true
    else
      render plain: "Link não encontrado", status: 404
    end
  end

  private

  def link_params
    params.require(:link).permit(:original_url)
  end
end
