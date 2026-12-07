# SaaS Analytics Project — Data Dictionary

This document describes all seven datasets and their columns.

                   dataset              column_name data_type                                                    description column_category
                 users.csv                  user_id    STRING                                         Unique user identifier     Primary Key
                 users.csv              signup_date      DATE                                         User registration date            Date
                 users.csv                  country    STRING                                                   User country       Dimension
                 users.csv      acquisition_channel    STRING                                  Marketing acquisition channel       Dimension
                 users.csv              device_type    STRING                                               User device type       Dimension
                 users.csv             company_size    STRING                                          Company size category       Dimension
                 users.csv                 industry    STRING                                                  User industry       Dimension
        product_events.csv                 event_id    STRING                                        Unique event identifier     Primary Key
        product_events.csv                  user_id    STRING                                   User who performed the event     Foreign Key
        product_events.csv               event_name    STRING                                          Name of product event       Dimension
        product_events.csv          event_timestamp TIMESTAMP                                         Date and time of event       Timestamp
        product_events.csv                 platform    STRING                                  Platform where event occurred       Dimension
experiment_assignments.csv            experiment_id    STRING                                          Experiment identifier  Experiment Key
experiment_assignments.csv                  user_id    STRING                                       Assigned user identifier     Foreign Key
experiment_assignments.csv         experiment_group    STRING                                     Control or treatment group       Dimension
experiment_assignments.csv     assignment_timestamp TIMESTAMP                                Experiment assignment timestamp       Timestamp
experiment_assignments.csv              is_eligible   BOOLEAN                        Whether user is eligible for experiment            Flag
   experiment_outcomes.csv            experiment_id    STRING                                          Experiment identifier  Experiment Key
   experiment_outcomes.csv                  user_id    STRING                                                User identifier     Foreign Key
   experiment_outcomes.csv         experiment_group    STRING                                      Assigned experiment group       Dimension
   experiment_outcomes.csv          is_activated_7d   BOOLEAN                           Whether user activated within 7 days             KPI
   experiment_outcomes.csv     onboarding_completed   BOOLEAN                               Whether onboarding was completed             KPI
   experiment_outcomes.csv       feature_adopted_7d   BOOLEAN                   Whether user adopted a feature within 7 days             KPI
   experiment_outcomes.csv               engaged_7d   BOOLEAN                         Whether user was engaged within 7 days             KPI
   experiment_outcomes.csv              retained_d7   BOOLEAN                               Whether user was active on Day 7             KPI
   experiment_outcomes.csv             retained_d30   BOOLEAN                              Whether user was active on Day 30             KPI
   experiment_outcomes.csv             outcome_date      DATE                                        Outcome evaluation date            Date
   experiment_outcomes.csv  outcome_window_complete   BOOLEAN                     Whether the observation window is complete            Flag
         subscriptions.csv          subscription_id    STRING                                 Unique subscription identifier     Primary Key
         subscriptions.csv                  user_id    STRING                                     Associated user identifier     Foreign Key
         subscriptions.csv                plan_type    STRING                                              Subscription plan       Dimension
         subscriptions.csv      subscription_status    STRING                                            Subscription status       Dimension
         subscriptions.csv               start_date      DATE                                        Subscription start date            Date
         subscriptions.csv                 end_date      DATE Subscription end date; may be missing for active subscriptions            Date
         subscriptions.csv            monthly_price   NUMERIC                                     Monthly subscription price         Measure
              sessions.csv               session_id    STRING                                      Unique session identifier     Primary Key
              sessions.csv                  user_id    STRING                                     Associated user identifier     Foreign Key
              sessions.csv            session_start TIMESTAMP                                        Session start timestamp       Timestamp
              sessions.csv              session_end TIMESTAMP                                          Session end timestamp       Timestamp
              sessions.csv session_duration_minutes   INTEGER                                    Session duration in minutes         Measure
              sessions.csv                 platform    STRING                                               Session platform       Dimension
              sessions.csv             events_count   INTEGER                                    Number of events in session         Measure
              sessions.csv             session_date      DATE                                          Session calendar date            Date
         feature_usage.csv                 usage_id    STRING                                Unique feature usage identifier     Primary Key
         feature_usage.csv                  user_id    STRING                                     Associated user identifier     Foreign Key
         feature_usage.csv             feature_name    STRING                                        Name of product feature       Dimension
         feature_usage.csv               usage_date      DATE                                          Date of feature usage            Date
         feature_usage.csv              usage_count   INTEGER                                Number of feature uses recorded         Measure
         feature_usage.csv session_duration_minutes   INTEGER                              Feature usage duration in minutes         Measure
         feature_usage.csv                 platform    STRING                             Platform used for feature activity       Dimension