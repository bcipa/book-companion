Rails.application.routes.draw do
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  resources :books do
    # Hardcover.app book search (used to autofill the new-book form).
    get :search, on: :collection, controller: :book_searches, action: :index
    resources :chapters, shallow: true, except: :index do
      # Add / update / remove a character's appearance in a chapter.
      resources :chapter_characters, only: %i[create update destroy], shallow: true
      # Link / unlink a location to a chapter.
      resources :chapter_locations, only: %i[create destroy], shallow: true
    end
    resources :characters, shallow: true, except: :index do
      resources :character_relationships, only: %i[create update destroy], shallow: true
    end
    resources :locations, shallow: true, except: :index
  end

  # Events live on a book / chapter / character timeline (polymorphic create).
  resources :events, only: %i[create show edit update destroy] do
    patch :move, on: :member
  end

  # Polymorphic notes for chapters, characters, appearances, events, locations.
  resources :notes, only: %i[create destroy]

  # "My Library" — the book index — is the home page.
  root "books#index"
end
