Sequel.seed(:development, :test) do
  def run
    DB[:geeks].insert(name: "Mike", stack: "Sinatra React", resume: "Available")
    DB[:geeks].insert(name: "Alex", stack: "Ruby React", resume: "Available")
    DB[:geeks].insert(name: "Martha", stack: "Rails", resume: nil)
    DB[:geeks].insert(name: "Juri", stack: "Java", resume: "Available")
    DB[:geeks].insert(name: "Andrew", stack: "PHP", resume: nil)
    DB[:geeks].insert(name: "Nina", stack: "Node", resume: "Available")
    DB[:geeks].insert(name: "Bob", stack: "Front end", resume: "Available")
    DB[:geeks].insert(name: "Kate", stack: "PHP", resume: nil)
    DB[:geeks].insert(name: "Boris", stack: "Full stack", resume: "Available")
  end
end