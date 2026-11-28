namespace "/api/v1" do
  get "/geeks" do
    geeks = Geek.dataset
    geeks = geeks.where(Sequel.ilike(:name, "%#{params[:name]}%")) if params[:name]
    geeks = geeks.where(Sequel.ilike(:stack, "%#{params[:stack]}%")) if params[:stack]
    collection_to_api(geeks.all)
  end

  get "/geeks/:id" do
    geek = Geek[params[:id].to_i]
    halt 404, { error: "Geek not found" }.to_json unless geek
    geek.to_api.to_json
  end
end