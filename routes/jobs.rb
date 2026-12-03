namespace "/api/v1" do
  # Все вакансии с динамическими фильтрами (?place=Remo, ?name=React)
  get "/jobs" do
    jobs = Job.dataset
    [:place, :name].each do |filter|
      jobs = jobs.send("by_#{filter}", params[filter]) if params[filter] && !params[filter].empty?
    end
    collection_to_api(jobs.all)
  end

  # Вакансии компании по её имени (/jobs_company/MoGo)
  get "/jobs_company/:name" do
    company = Company.where(name: params[:name]).first
    halt 404, { message: "Company Document Not Found", status: 404, params_id: params[:name] }.to_json unless company

    jobs = Job.where(company_id: company.id).all
    halt 404, { message: "Documents Not Found", status: 404, params_id: params[:name] }.to_json if jobs.empty?

    collection_to_api(jobs)
  end

  # Одна вакансия (формат из Части 4: /job/:id с values.to_json и кастомным 404)
  get "/job/:id" do
    job = Job[params[:id].to_i]
    halt 404, { message: "Document Not Found", status: 404, params_id: params[:id] }.to_json unless job
    job.values.to_json
  end

  # Одна вакансия (формат /jobs/:id)
  get "/jobs/:id" do
    job = Job[params[:id].to_i]
    halt 404, { message: "Document Not Found", status: 404, params_id: params[:id] }.to_json unless job
    job.to_api.to_json
  end
end