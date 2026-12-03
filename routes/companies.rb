namespace "/api/v1" do
  # Все компании с фильтрацией по name и/или location
  # Пример: GET /api/v1/companies?name=Mo&location=Ne
  get "/companies" do
    companies = Company.dataset
    companies = companies.by_name(params[:name]) if params[:name] && !params[:name].empty?
    companies = companies.by_location(params[:location]) if params[:location] && !params[:location].empty?
    collection_to_api(companies.all)
  end

  # Одна компания (формат из Части 4: /company/:id с полным values.to_json)
  get "/company/:id" do
    company = Company[params[:id].to_i]
    halt 404, { error: "Company not found" }.to_json unless company
    company.values.to_json
  end

  # Одна компания (формат /companies/:id)
  get "/companies/:id" do
    company = Company[params[:id].to_i]
    halt 404, { error: "Company not found" }.to_json unless company
    company.to_api.to_json
  end

  # Вакансии компании по её имени (Часть 4: /company_jobs?name=Mo)
  get "/company_jobs" do
    Company.company_jobs(params[:name])
  end

  # Вакансии компании по её id
  get "/companies/:id/jobs" do
    company = Company[params[:id].to_i]
    halt 404, { error: "Company not found" }.to_json unless company
    collection_to_api(company.jobs)
  end

  # Создание компании (принимает и JSON-тело, и ?name=...&location=...)
  post "/companies" do
    body = request.body.read
    data = body.empty? ? params : JSON.parse(body, symbolize_names: true)
    company = Company.create(name: data[:name], location: data[:location])
    status 201
    company.values.to_json
  rescue Sequel::ValidationFailed, Sequel::NotNullConstraintViolation, JSON::ParserError => e
    halt 422, { error: e.message }.to_json
  end

  put "/companies/:id" do
    company = Company[params[:id].to_i]
    halt 404, { error: "Company not found" }.to_json unless company
    body = request.body.read
    data = body.empty? ? params : JSON.parse(body, symbolize_names: true)
    company.update(data.slice(:name, :location))
    company.to_api.to_json
  rescue Sequel::ValidationFailed, JSON::ParserError => e
    halt 422, { error: e.message }.to_json
  end

  delete "/companies/:id" do
    company = Company[params[:id].to_i]
    halt 404, { error: "Company not found" }.to_json unless company
    deleted = company.to_api
    company.destroy
    { deleted_company: deleted, status: "success" }.to_json
  end
end