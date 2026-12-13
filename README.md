# My First Rails App

The first Rails application from The Odin Project's
[Installing Rails](https://www.theodinproject.com/lessons/ruby-on-rails-installing-rails) lesson.
It was made with `rails new` and a scaffold:

```bash
rails generate scaffold car make:string model:string year:integer
rails db:migrate
```

## Run it

```bash
bundle install
bin/rails db:prepare
bin/rails server
```

Then open http://localhost:3000/cars to list, add, edit and delete cars.

## Tests

```bash
bin/rails test
```

The scaffold's tests and RuboCop run on GitHub Actions after every push.
