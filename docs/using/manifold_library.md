---
id: manifold_library
title: Manifold Library
sidebar_label: Manifold Library
---

## What Are Library Views?

By default each Manifold homepage showcases Projects as an array of selectable thumbnails with basic title and author information. This “library view” gives readers the ability to browse an entire catalog of work at a glance.

The homepage library view is configurable by those who manage the instance and can be set to display Projects in curated collections. Other library views are more fixed and display Projects in pre-configured paradigms. Curated or pre-configured, all library views have discrete landing pages, display the Manifold menu and footer, and include links to easily navigate to other library views, as well as user-specific content.

:::note Projects Outside the Library
Alternatively, library views can be disabled throughout an instance to cultivate a different experience where readers are instead directed to specific Projects from an existing web presence. It is also possible to selectively remove individual Projects from the library experience. See [Properties](../administering/configuring/properties.md#disable-library-views) to learn more about those options.
:::

## Manifold Menu

The main Manifold menu appears at the head of all frontend library views. The menu can be configured to display a custom logo and render in different color schemes (see [Theme Settings](../administering/configuring/theme_settings)).

Functionally, the menu serves as a means for readers to navigate between different library views (**Home**, **Projects**, **Journals**, **Reading Groups**) and search for content across the entire instance. These uses are discussed in the following sections on this page.

The Manifold menu is also where readers access their profiles, notification settings, and manage their Reading Group enrollment. See [Your Account](../using/your_account.md) and [Reading Groups](../using/reading_groups.md) for more about those uses.

### Home

The default landing page (or Home page) for an instance is highly configurable. The page is made up of the Manifold menu, an optional Feature section, a library view of Projects, followed by a navigation menu and the instance Footer. The Feature and Footer sections are beyond the scope of this page and are considered, respectively, in the [Features](../backend/features.md) and [Footer](../administering/configuring/properties.md#footer) documentation.

Out of the box, the library view on the Home page displays a maximum of sixteen Projects, ordered alphabetically by title under a heading that reads “Our Projects.” 

Alternatively, those users who are maintaining an instance can employ [Project Collections](../backend/project_collections.md) to control which Projects are displayed on the Home page and how they are ordered and grouped. Thus it is possible to portion out the Manifold landing page by theme, around specific events or conferences, current events, or as a means to suggest materials to readers they may not have otherwise considered to be of interest.

### Projects

The **Projects** pages displays, as the name suggests, all of the Projects in an instance in a paginated view, depicted by their thumbnails. Using the search field and two dropdown filters beside the page heading, readers can search for specific Projects, sort the listings alphabetically by title, date, or limit Projects by [Subject](../administering/configuring/project_subjects.md) or [Featured Status](../backend/projects.md#featured).

:::tip Share Your View
Sorting Projects with using dropdowns creates a stable URL that can be shared so others can land on the page with the same results.
:::

### Journals

Like the Projects page, the **Journals** library view represents every journal on the instance with its thumbnail or logo in a paginated grid view below a search bar and two dropdowns to filter the listings by title, creation or modification date, and subject. See the [Journals section](../backend/journals.md) for more on how these features work individually and in tandem with one another.

:::note I Don’t See a Journals Listing
The listing for Journals will only appear if there is a Journal in the instance *and* your user credentials allow you to access it. E.g., If you have a Reader role and the instance has a Journal in Draft Mode, the Journals listing will not appear for you.
:::

### Reading Groups

The **Reading Groups** menu link opens onto a view that lists all of the instance’s *public* Reading Groups. This providers users the means to quickly review those Groups that are openly available for them to join.

The Reading Group listings can be searched and sorted. The search and dropdown combobox to perform those tasks are displayed before the Reading Group list on the right. For more on the available sorting options, see the [Reading Groups documentation](../using/reading_groups.md).

#### Versus “My Reading Groups”

The **Reading Groups** link in the Manifold menu differs from the **My Reading Groups** link that appears in both the user (or avatar) dropdown menu and the library navigation (discussed below) in one respect: the latter takes a user to a more personalized listing of just those Reading Groups that user is a member, some of which may be private.

The tabs atop the Reading Group listings in either space allows a user to quickly change from one view to the other, moving from the My Reading Groups subpage to the Public Reading Groups one.

:::note They Both Look the Same to Me!
If you are seeing the same view when you select either the **Reading Groups** or **My Reading Groups** options, then the instance you are viewing does not have Public Reading Groups enabled.

In this state, both of these links will resolve to a Reading Group landing page that only lists those Reading Groups of which you are a member.
:::

## Library Navigation

For users who have logged into the instance, there appear on every Library and Project landing page, just before the Manifold footer, five navigation links labelled **Projects**, **Journals**, **Project Collections**, **My Starred**, and **My Notes**. From the **Journals** view, the navigation links alter slightly, providing a new options for **Journal Issues**.

The first two links—**Projects** and **Journals**—mirror the links of the same names in the main Manifold menu and direct readers to the all Projects and Journals views described above. The **Journal Issues** view, available as a navigation option only from the **Journanls** view, allows readers to see every issue of every journal in one, paginated viewe. The behavior of the remaining links works as follows:

### Project Collections

The **Project Collections** link takes the user to a paginated view of all “visible” Project Collections, instead of just those chosen to appear on the Home page. Visit the [Project Collection documentation](../backend/project_collections.md) for more about Project Collections and their visibility settings.

### My Starred

Selecting **My Starred** from the navigation menu (or from the user dropdown in the main menu) opens a view onto all the content a user has collected into their My Starred Group. The idea is for this page to function as a shortcut for users to quickly navigate to the content on the instance in which they are most interested.

Starred items in this space are grouped into buckets that reflect their nature: **Projects**, **Texts**, **Text Sections**, **Resource Collections**, and **Resources**. Unlike the homepage for a Reading Group, it is not possible to reorder or add context to the materials gathered here.

See the [Collecting section](../using/collecting.md) for more on how content is Starred and collected. The [Reading Group documentation](../using/reading_groups.md) will likewise offer some insight on how Starred content functions in that context.

### My Notes

The link to **My Notes** opens a view for a user to see all their Annotations and Highlights across an entire Manifold instance in one place. This view can also be accessed by selecting the **My Notes + Comments** option from the user dropdown in the main menu bar. These engagements are displayed in a paginated list and include results from all Reading Groups, both public and private.

Users can filter the displayed results by Text, Reading Group, or by Kind (public or private annotation or just highlights) using the dropdown fields that appear atop the lists. Those filters can also be used in tandem, thus a user can select a particular Text and further refine the filter by a specific group or kind.

It is worth noting that this view only displays your own annotations and highlights and note those of any other users.

:::note Missing Links?
Links to **My Starred** and **My Notes** *only* appear after logging in; users who aren’t logged into the instance will see only navigation links for **Projects** and **Project Collections**. A link to **Journals** will also appear for logged-in users if there is a Journal set up on the instance and their user account has credentials to view it.
:::

## Search

The magnifying glass icon in the Manifold menu opens a search bar that allows readers to look for specific content across an entire instance. Manifold searches support phrasal and keyword inputs as well as negations:

Users can search for specific phrases enclosed in quotation marks to look for exact matches in runs of text (e.g., `"fear is the mind killer"`). It is also possible to combine the quotation-mark operators with negations by appending a minus sign before elements and phrases to be omitted from the results (e.g., `-negate -this keep that` or `-"no to all of this"`). In practice this means it’s possible to search for `"fear is" -"fear itself"` to get results from Frank Herbert’s *Dune* (“fear is the mind killer”) but not Roosevelt’s speech.

Quoting a phrase will still apply stemming, thus Manifold takes into account misspellings, ignores cases, etc. When negations are employed, they follow the NOR paradigm instead of NAND. If a search includes `-apples -bananas`, Manifold will exclude results that mention apples or bananas instead of excluding results that only include both apples and bananas.

Manifold searches use URL parameters, such that granular information about a search is built into the search URL. This makes it possible to share search results simply by sharing the search URL.

URL facets appear at the end of the search URL, following the question mark, the word *facets*, and the equal sign: `?facets=`. Facets correspond to the filters used to tailer your search, represented by the list of seven checkboxes under the search bar:

- Everything
- Projects
- Journals
- Resources
- Texts
- Annotations
- Full Texts

Those filters can work singly or in tandem. In the example below a search was made for *Dracula* with the checkboxes for **Projects** and **Texts** selected, meaning the system is returning results for titles of *public* projects and full text searches of every *public* text on the site.

```html
https://{domain-name}/search?facets=Project%2CText&keyword=dracula
```

:::tip Search Not Working?
Are you searching for something you know is in the system but you’re not getting any results? That’s likely because Projects in Draft status are *not* indexed by Manifold for search. Once the Project is toggled out of Draft, the system will index its content and make it available to be returned in search results (see [Project Properties](../backend/projects.md#draft-mode)).
:::