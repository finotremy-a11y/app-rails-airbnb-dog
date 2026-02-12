# Airbnb Dog

A modern Ruby on Rails platform that connects dog owners with professional dog sitters. Find trusted caregivers to walk and care for your furry companions, schedule strolls, and build a reliable network of pet care providers.

## Features

- **Dog Owner Profiles**: Create and manage profiles for your dogs with detailed information
- **Dogsitter Profiles**: Sign up as a professional dog sitter and showcase your experience
- **Stroll Booking**: Schedule dog walks and sitting sessions with verified sitters
- **City-Based Search**: Find services available in your area
- **Pet Care Matching**: Connect dog owners with suitable sitters based on needs and availability
- **Geolocated Services**: Support for multiple cities and neighborhoods

## Technology Stack

- **Ruby**: 3.x
- **Rails**: 7.x
- **Database**: SQLite3 (development), PostgreSQL (production-ready)
- **Frontend**: ERB templates, CSS, JavaScript

## Setup Instructions

### Prerequisites

- Ruby 3.0 or higher
- Rails 7.0 or higher
- SQLite3 or PostgreSQL
- Bundler

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd airbnb_dog
```

2. Install dependencies:
```bash
bundle install
```

3. Setup the database:
```bash
rails db:create
rails db:migrate
rails db:seed
```

4. Start the development server:
```bash
rails server
```

The application will be available at `http://localhost:3000`

## Project Structure

```
app/
├── models/           # Dog, Dogsitter, Stroll, City, etc.
├── controllers/      # Application logic for handling requests
├── views/           # ERB templates for UI
├── helpers/         # Helper methods for views
├── assets/          # Stylesheets and images
└── javascript/      # JavaScript components

config/
├── routes.rb        # Application routes
├── database.yml     # Database configuration
└── environments/    # Environment-specific settings

db/
├── migrate/         # Database migrations
└── seeds.rb         # Seed data for development
```

## Models

- **Dog**: Pet profiles with breed, age, and owner information
- **Dogsitter**: Professional dog care providers with ratings and availability
- **Stroll**: Scheduled dog walking or sitting sessions
- **City**: Geographic regions for service availability

## Database Commands

Create database:
```bash
rails db:create
```

Run migrations:
```bash
rails db:migrate
```

Seed sample data:
```bash
rails db:seed
```

Reset database:
```bash
rails db:reset
```

## Testing

To run the test suite:
```bash
rails test
```

## Development

To open the Rails console:
```bash
rails console
```

To generate a new migration:
```bash
rails generate migration MigrationName
```

## API Usage

The application provides RESTful endpoints for managing dogs, dogsitters, and strolls.

### Examples:
- `GET /dogs` - List all dogs
- `POST /dogs` - Register a new dog
- `GET /dogsitters` - List available sitters
- `POST /dogsitters` - Sign up as a sitter
- `GET /strolls` - View scheduled strolls
- `POST /strolls` - Book a new stroll

## Features in Development

- Rating and review system for sitters
- Real-time notifications for booking confirmations
- Payment integration
- Advanced search filters
- Mobile app version

## Deployment

The application is configured for Docker deployment. Use the provided `Dockerfile` for containerization.

## Contributing

1. Create a new branch for your feature
2. Make your changes
3. Write or update tests
4. Submit a pull request

## License

This project is part of The Hacking Project curriculum.

## Support

For issues or questions, please refer to the project documentation or contact the development team.
