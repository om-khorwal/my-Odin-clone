# ************************
# Path - Data Engineering
# ************************
path = Seeds::PathBuilder.build do |path|
  path.title = 'Cybersecurity'
  path.short_title = 'Cybersecurity Path'
  path.description = "Learn the fundamentals of cybersecurity, including system vulnerabilities, network defense, and ethical hacking. This course equips you with practical skills to protect digital systems and data from cyber threats."
  path.badge_uri = 'badge-data-engineering.svg'
  path.identifier_uuid = 'dc339118-6f80-4fb1-8385-21b15d3e5919' # Unique identifier for the path
  path.position = 3 # Position of the path in the list of courses
  # path.default_path = true  # Set as the default path
  # Position of the path in the list of courses
  # path.default_.
end

#######################
# Course - cybersecurity
#######################

course = path.add_course do |course|
  course.title = 'Cybersecurity'
  course.description = 'A hands-on course in cybersecurity, teaching you Python, SQL, ETL pipelines, data storage, distributed processing, and analytics.'
  course.identifier_uuid = '404afec6-1632-402b-b38c-e5b0f502e4c4' # Unique identifier for the course
  course.badge_uri = 'badge-data-engineering.svg'
end

# +++++++++++++++++++++++++++++++
# SECTION - Linux for Cybersecurity
# +++++++++++++++++++++++++++++++

course.add_section do |section|
  section.title = 'Linux for Cybersecurity'
  section.description = 'This section introduces you to linux basics for cyber tasks, including data processing and automation.'
  section.identifier_uuid = '73df79e0-23bc-4427-8691-02bc9fc92763'

  section.add_lessons(
    cybersecurity_lessons.fetch('Linux Introduction') # Only Python Introduction
  )
end

course.delete_removed_seeds
