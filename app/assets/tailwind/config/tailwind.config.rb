# app/assets/tailwind/config/tailwind.config.rb

Tailwind.configure do |config|
  # Files Tailwind should scan for classes
  config.content = [
    "./app/views/**/*.html.erb",
    "./app/helpers/**/*.rb",
    "./app/javascript/**/*.js",
    "./node_modules/flowbite/**/*.js"  # <-- Added Flowbite path
  ]

  # Theme customization
  config.theme.extend = {
    colors: {
      primary: "#1DA1F2",
      secondary: "#14171A"
    }
  }

  # Add plugins here
  config.plugins = [
    # Flowbite plugin (optional if you want to use it)
    "flowbite/plugin"
  ]
end

