namespace "/api/v1" do
  get "/companies" do
    companies = Company.dataset
    companies = companies.where(Sequel.ilike(:name, "%#{params[:name]}%")) if params[:name]
    companies = companies.where(Sequel.ilike(:location, "%#{params[:location]}%")) if params[:location]
    collection_to_api(companies.all)
  end

  get "/companies/:id" do
    company = Company[params[:id].to_i]
    halt 404, { error: "Company not found" }.to_json unless company
    company.to_api.to_json
  end

  get "/companies/:id/jobs" do
    company = Company[params[:id].to_i]
    halt 404, { error: "Company not found" }.to_json unless company
    collection_to_api(company.jobs)
  end
end