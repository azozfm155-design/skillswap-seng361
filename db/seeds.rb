[ [ "Centre", "centre@example.com", true ], [ "Sara", "sara@example.com", false ], [ "Omar", "omar@example.com", false ] ].each do |name, email, centre|
  User.find_or_create_by!(email: email) { |u| u.assign_attributes(name: name, centre: centre, password: "password123") }
end
