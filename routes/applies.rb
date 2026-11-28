namespace "/api/v1" do
  get "/applies" do
    applies = Apply.dataset
    applies = applies.where(read: params[:read] == "true") if params[:read]
    applies = applies.where(invited: params[:invited] == "true") if params[:invited]
    collection_to_api(applies.all)
  end

  get "/applies/:id" do
    apply_item = Apply[params[:id].to_i]
    halt 404, { error: "Apply not found" }.to_json unless apply_item
    apply_item.to_api.to_json
  end
end