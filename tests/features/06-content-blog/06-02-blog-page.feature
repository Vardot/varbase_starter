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
