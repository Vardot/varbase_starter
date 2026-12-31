@regression @any @content
Feature: Frontend Pages - Blog Listing Page
      As a site visitor
      I want to see the blog listing page
      So that I can browse blog posts.

  @check @local @development @staging @production
  Scenario: Check that the blog listing page loads correctly
    Given I am an anonymous user
     When I go to "/blog"
      And wait
     Then I should see "Blog"
      And I should not see "Page not found"

  @check @local @development @staging @production
  Scenario: Check that the blog listing page shows blog posts
    Given I am an anonymous user
     When I go to "/blog"
      And wait
     Then I should see "Blog post"

  @check @local @development @staging @production
  Scenario: Check that a blog post page loads with breadcrumbs
    Given I am an anonymous user
     When I go to "/blog/case-studies-successful-websites-powered-varbase"
      And wait
     Then I should see "Case Studies"
      And I should see "Home"
      And I should see "Blog"

  @check @local @development @staging @production
  Scenario: Check that a blog post page has the main navigation
    Given I am an anonymous user
     When I go to "/blog/case-studies-successful-websites-powered-varbase"
      And wait
     Then I should see "About Varbase"
      And I should see "Contact Us"

  @check @local @development
  Scenario: Check that visitors can filter the blog posts by type
    Given I am an anonymous user
     When I go to "/blog"
      And wait
     Then I should see "Showing 1-12"
      And I should see "The Community Behind Varbase"
     When I select "Tutorials" from "Type"
      And I press "Apply Filter"
      And I wait until the page is loaded
     Then I should see "Getting Started with Varbase"
      And I should not see "The Community Behind Varbase"

  @check @local @development
  Scenario: Check that a blog post shows its type, related articles and a button to the contact page
    Given I am an anonymous user
     When I go to "/blog/getting-started-varbase-step-step-guide-first-time-users"
      And wait
     Then I should see "Tutorials" in the "main .taxonomy" element
      And I should see "Related Articles"
      And I should see 3 "[class*='blog-related'] .card" elements
      And the element "main a.btn-primary[href$='/contact-us']" should be displayed

  # The pages of the tags are in no menu. The tag "Varbase" has more than ten
  # posts, so its page has the short pager, which no other listing uses.
  @check @local @development
  Scenario: Check that every tag page opens, and that a tag with many posts has a pager
    Given I am an anonymous user
     When I open every tag page and stay on the first one with a pager
     Then I should see "Page 1"
     When I click on the link with the title "Go to next page"
      And I wait until the page is loaded
     Then I should see "Page 2"
      And the heading hierarchy should be valid
