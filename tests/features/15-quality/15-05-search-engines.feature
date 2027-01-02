@regression @any @content
Feature: Quality - Search engines
      As a site owner
      I want every main page to have a description and its full address
      So that search engines and shared links show the right text and page.

  @check @local @development
  Scenario Outline: The <page> page has a description and its full address
    Given I am an anonymous user
     When I go to "<path>"
      And wait
     Then the element "meta[name='description']" with the attribute "content" and the value containing "<text>" should exist
      And the element "link[rel='canonical']" with the attribute "href" and the value containing "://" should exist

    Examples:
      | page          | path           | text                                     |
      | home          | /              | Build fast, secure, and accessible       |
      | about varbase | /about-varbase | Varbase is an enterprise Drupal          |
      | features      | /features      | What you get with Varbase                |
      | blog listing  | /blog          | Insights, updates, and stories           |
      | contact us    | /contact-us    | Ask a question or tell us about          |
      | search        | /search        | Search the blog posts and pages          |
