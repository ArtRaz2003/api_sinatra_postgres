namespace "/api/v1" do
  get "/jobs" do
    jobs = Job.dataset
    jobs = jobs.where(Sequel.ilike(:name, "%#{params[:name]}%")) if params[:name]
    jobs = jobs.where(Sequel.ilike(:place, "%#{params[:place]}%")) if params[:place]
    collection_to_api(jobs.all)
  end

  get "/jobs/:id" do
    job = Job[params[:id].to_i]
    halt 404, { error: "Job not found" }.to_json unless job
    job.to_api.to_json
  end
end