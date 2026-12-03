class Apply < Sequel::Model
  many_to_one :job
  many_to_one :geek

  def self.read
    where(read: true).all
  end

  def self.unread
    where(read: false).all
  end

  def to_api
    {
      id: id,
      job_id: job_id,
      geek_id: geek_id,
      read: read,
      invited: invited
    }
  end
end