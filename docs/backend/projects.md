---
id: projects
title: Projects
sidebar_label: Projects
---
import Tabs from '@theme/Tabs';
import TabItem from '@theme/TabItem';
import Spec from "@theme/Spec";
export const defaultImageFormats = "GIF, JPEG, JPG, PNG";

:::location
The Project detail views discussed in this section are accessed by selecting a Project from a list or library view while in the Manifold Backend.

Users with **Admin**, **Editor**, or **Marketeer** roles can edit any Project in an instance. **Project Creators** can edit only Projects they’ve created. Users with the default **Reader** role don’t have access to the backend by default but can be given permission to specific Projects on a one-off basis (see [Users](../backend/users.md) and [Managing Access](../backend/projects.md#access)).
:::

## What is a Project?

Each Manifold instance comprises a library of Projects. Those Projects are the principal grouping mechanism in Manifold. They provide a framework to serve scholarly content in a singular reading experience that is thoughtfully curated and intentionally cohesive. Projects are made up of modular Content Blocks that contain Texts and Resources, as well as descriptive media and metadata. Projects can be simple or complex and range from static to iterative expressions.

Projects display as thumbnails in a paginated grid on an instance’s homepage, the All Projects view, as well as in Project Collection views by way of the following paths:

  ``` bash title="Homepage"
  https://{domain-name}
  ```

    ``` bash title="All Projects View"
  https://{domain-name}/projects
  ```

    ``` bash title="All Project Collections"
  https://{domain-name}/project-collectinos
  ```

    ``` bash title="Individual Project Collection Page"
  https://{domain-name}/project-collectinos/{collection-slug}
  ```

Projects (as well as portions of Projects) can also be collected and curated within [Reading Groups](../using/reading_groups.md#search-and-add-content).

## Interface Overview

Within this view, you can create, preview, or delete Projects; add to them Texts and Resources; determine how and for whom they will render; and export them for safe keeping at your institutional repository or preservation agency of your choice.

The Project details page is made up of three parts: a header up top, a sidebar floating on the left, and an editing pane taking up central space of your viewport. These three elements each adapt to the context of your work and location within a Project.

The Project header displays the title and subtitle of the Project along with options to **Preview** or **Delete** it. When you drill down into the records for individual Texts or Resources contained within the Project, the Header will add a link to return to this view and provide additional options specific to the context of your work (see [Texts](../backend/texts.md) and [Resources](../backend/resource.md)).

The Sidebar Menu groups into categories all the various Project options available to you from the Manifold Backend. As you navigate through this menu, different fields and controls will display in the Editing Pane that are all considered fully in the sections below, beginning with [Properties](../backend/projects.md#properties).

As you drill down into individual Text and Resource records, the Sidebar menu will adapt, providing new options suitable to the context of your work.

The Editing Pane displays a Project's settings and fields, based on the Sidebar Menu item you have selected. In this space you can add the files and metadata that make up your Project as well as adjust the configuration for its display to readers.

## Creating Projects

The **Add a New Project** button is accessible from the **Dashboard** or **Projects** menus. When that option is selected, the system kicks off the Project creation process by asking for some basic details about the Project you are creating. *Only* the **Title** field is required to create the Project, and any information provided at this stage can be edited later.

The four options in the **Layout** section of this page inform the system how to begin scaffolding out the Content Blocks that will make up your Project. If you select **Yes** for the first prompt, the system will include a **Texts** Content Block; **No** will exchange that block for a **Table of Contents** one. The other three questions are more straight forward: affirmative responses will add **Resources**, **Markdown**, or **Recent Activity** Content Blocks to your Project, respectively. If you select **No**, the system will simply not stage those Blocks for you (see the [Layout section](../backend/projects.md#layout) for more about Content Blocks).

You can safely ignore this section and edit your Project’s layout later.

## Analytics

This view displays Project-specific engagement, aggregating user activity with it into five reports, which can be configured to return information for specific periods of time.

#### Setting a Date Range

At the top of the view, the system provides options to configure custom or pre-set date ranges for which the subsequent reports will return values.

The **Start** and **End Date** fields are a means to manually set a specific range of time on which the system will return user engagement information. Dates can be entered manually in the month, date, year format or selected from the date picker that appears when your cursor lands in this field.

Alternatively, the **Choose a Range Preset** field offers four button options that will adjust the reports to pre-defined date ranges: **Last week** corresponds to the Sunday through Saturday before the current span of days, **Last month** refers to the entirety of calendar month before the current one, **Last 7 days** includes the current day as the seventh, and **Last 30 days** does likewise—day 30 is the current day.

#### Reports

Following the date constraint options, the system displays six usage reports, some with multiple data points, reflecting user activity with the Project during the defined time span.

1. Rendered in a line chart, the **Visitors** report shows the number of unique visitors accessing any page on the instance during the set time span. Visits are tied to a user’s browser. A user with multiple tabs open to the site in the same browser will be counted only once. But if the same user accesses an instance from two different browsers, they will be recorded as two different visitors.

2. The **Annotations** report is broken into four categories: Annotations, Public, Private, and Reading Groups. The first displays the tally of all annotations added to Texts contained within the Project during the selected time period. The next two categories show the number of annotations made under the banner of **My Public Annotations** and **My Private Annotations** in the Reader’s pop-up menu. The last category shows the number all annotations to a Project Text’s made within the context of a Reading Group, regardless of the Reading Group’s privacy settings. The value displays in the first category, Annotations, should equal the sum of the other three.

3. The value shown in the **Highlights** report corresponds to the total number of passages that have been highlighted during the selected time period. The system aggregates highlights from all of the Project’s Texts during that span, regardless of privacy setting or affiliation with Reading Groups.

4. **Downloads** tracks the number of times users have activated any [Download calls-to-action](../backend/projects.md#calls-to-action) buttons in the Project’s Hero Block. If there are more than one Download calls-to-action buttons, this figure will aggregate the number of times each has been used into one figure here.

    :::info Download Records
    The Download analytic was introduced in June, 2025. Download data before that time was not tracked and thus is not reported in this space. Only Downloads made after that data will appear in this report.
    :::

5. Each time a user stars a Project, the system creates a record of it. When a user un-stars a Project, that record is destroyed. The value shown in the **New Stars** report is the total number of star records that were newly created for the Project and still existing during the date range selected.

6. The **All Stars** report returns the total number of currently existing star records associated with the Project. The figure here is ***not*** affected by time constraints.

:::note Exporting Analytics
At present there is no mechanism to export Analytics data or mask from tracking the activity of specific users.
:::

## Properties

#### Title and Subtitle

These two fields reflect the name of your Project and display in the Hero Content Block on the Project's landing page. In Library views, only the main title is shown. In the Backend, both the title and subtitle appear in associated navigation menus.

For Projects that are Journal Issues, the Title and Subtitle entered here will only appear on the Issue landing page. In other library views they will be supplanted by the Journal’s Title or Issue Number, depending on context.

The **Title** field cannot be left empty; however **Subtitle** is optional.

#### Issue Number, Sort Number, and Volume Number

For only those Projects that are [Journal Issues](../backend/journals.md), these three fields appear in the interface so you can adjust how the Project functions within the context of the Journal of which it is a part.

The **Issue Number** field accepts single numbers as well as ranges of numbers, joined by either a hyphen or en dash (e.g. 1-2 or 1–2). Issue numbers appear in Journal library views and in the Journal navigational bar as breadcrumbs. Because Manifold accepts ranges of numbers, this value is stored in the system as a string and not a number.

The optional **Issue Sort Number** field tells the system how to sort the Issue against other Issues of the same Journal. For example, if you have `3–4` as the **Issue Number**, it would be useful to include `3` as your input in the **Issue Sort Number** space. If you don’t, Manifold will evaluate the string value `3–4`, looking specifically at what precedes the dash, converting it to a number, and sorting the Issue accordingly. Manifold is pretty smart, but it is not infallible. If you have a specific way you want the Issue to sort, let Manifold know.

For publications that group Issues into volumes, the **Volumes** dropdown allows you to select an ***existing*** Volume number with which to associate the new issue. Like Issue Numbers, Volume Numbers appear in Journal library views and in the Journal navigational bar as breadcrumbs.

New Volumes can be added to the system using the [Journals menu](../backend/journals.md#volumes).

#### Publication Date

Manifold uses the **Publication Date** to generate bibliographic citations for readers wanting to reference the work. The value saved here refers to the publication date for the Project as a whole.

Publication dates can also be saved to individual Texts within the Project. Publication dates for individual Texts supersede the publication date of the Project when citations are crated.

A Project's Publication Date can also serve as criteria for sorting and displaying Projects contained in [Project Collections](../backend/project_collections.md).

#### Slug

A slug is the part of a URL that directs a browser to a specific webpage within the context of a larger domain. The **Slug** field here is an opportunity for you to customize the address of the landing page for the Project you are modifying.

In Manifold all Project landing pages follow the same URL pattern: domain/path/slug. The domain represents the homepage for your entire instance; the path describes the nature of the address, in this case that it’s a Project; and then the slug, which identifies a specific project. In the following example, the slug is “the-lab-book”.

```
https://manifold.umn.edu/project/the-lab-book
```

When you create a new Project, the system automatically populates this field with a slug based on the Project’s title. If that’s not in keeping with your naming conventions, you can adjust it.

:::tip Best Practice
We recommend that you settle on a Slug before toggling your Project out of Draft mode to avoid potential 404 errors resulting from broken links.
:::

#### Thumbnail

The Project Thumbnail is the image associated with a Project. It appears to readers in Library views on the Manifold frontend above the Project title and layered under the Follow button.

The default thumbnail depicts a pair of glasses, a comment block, and a pencil. For new Projects, or for Projects that don't have a custom thumbnail, the default thumbnail appears here in the backend beneath the **Current** heading.

You can adjust the color scheme for the default thumbnail by selecting one of the six preset color swatches shown in the grid's center, labeled **Default**.

You can replace the default thumbnail with an image of your own by selecting “Upload a File” under **Custom**.

The Project Thumbnail, whether a system default or Custom one, will appear in the Project’s Hero Content Block until you replace it with a Cover Image.

<Spec
    title="Project Thumbnail Specs"
    items={[
        { key: "Max-Width", value: "160 px" },
        { key: "Max-Height", value: "160 px" },
        { key: "Format", value: "GIF, JPEG, JPG, PNG" },
    ]}
/>

#### Thumbnail Alt Text

When a custom thumbnail is added to a project, the Thumbnail Alt Text field appears. Here you can associate a brief plain-text description of the thumbnail that will be announced to readers using Assistive Technology. Benetech’s DIAGRAM Center site, “[How to Describe Images](https://poet.diagramcenter.org/how.html)” is a good reference for learning how to craft alt text. We generally recommend that alt text not exceed 150 characters (including spaces).

#### Subjects

Subject classifications illuminate the scope of material on your instance broadly and functionally provide a means for you to label and sort Projects. Subjects are actionable in two places in the application: On the frontend, Subjects appear on the **All Projects** library page in the **Show All** dropdown as a means for readers to filter and display only those Projects that match their selection. In the backend, Subjects can function as search criteria for “Smart” [Project Collections](../backend/project_collections.md).

Subjects can be assigned at the Project level here by any user who has the ability to edit the Project. The interface supports both typeahead or dropdown selection.

Because subjects take a high-level view of the body of work on your instance, the [catalog of Subjects](../administering/configuring/project_subjects.md) and the ability to add new Subject listings is the province of Admin users alone.

#### Tags

Tags function much like Subjects, but there are no means to edit or delete tags in the system.

Unlike Subjects, Tags can be created by any user who has permission to modify a Project and can be used to add further richness to the existing subject classification. Like Subjects, the Tag field provides a helper so that as you begin typing any similar tags that have already been created on your instance will be revealed.

To see how Tags can be used to curate Smart Collections, visit the [Project Collections](../backend/project_collections.md) section.

#### Open Graph

The Open Graph fields in this space correspond to when you share a project or journal issue’s URL over social media.

For a full discussion of what Open Graph is, what these three fields mean, and how they work in the context of Manifold, see the [Open Graph Content](../backend/openGraph.md) section.

Manifold will forward the project or journal issue’s title alongside the instance’s name as the **Open Graph Title** unless a custom value is supplied.

Likewise, Manifold will supply the **Description** associated with the project or journal issue if the **Open Graph Description** field is left blank. In situations where neither of those description fields have copy, the system will *not* provide third party systems with descriptive information about the project or journal issue. However, a Title and Image would still be supplied in keeping with the scheme outlined here.

Finally, Manifold supplies the project or journal issue’s Cover Image when no specific **Open Graph Image** is provided. If the project doesn’t have a Cover Image, then the instance’s [Header Logo](../administering/configuring/theme_settings.md) will be offered to third party systems.

#### Draft Mode

For use when wanting to load and edit a Project and its materials before publishing it for a broad readership. When toggled on, Projects are only visible to users logged in with Administrator, Editor, or Marketeer roles—and to Project Creators on Projects where they have **Can Modify Project** permissions. New Projects are set to Draft Mode by default, and Draft status is denoted in the Project library, as well as on the Project landing page.

When a Project is in Draft Mode, users who have permissions to view the Project may annotate, highlight, and even share Texts that are part of the Project. Links shared on social media will only work for those who also have permission to access the Project and are logged in. All annotations, comments, and highlights will persist with the Project's Text when Draft Mode is toggled off.

Determining when drafts are made public falls to the discretion of publishers.

#### Exclude from OAI-PMH

When this toggle is activated, this Project (or Journal Issue) and its associated metadata will not be included in any of the instance’s OAI-PMH sets. This toggle is an opt-out proposition. By default all Project metadata is included in an instance’s OAI-PMH feed.

See the [OAI-PMH Feed section](../administering/oai-pmh.md) for more information about sets and what metadata is distributed with them.

#### Exclude from the Manifold Directory

This toggle, while similar to the one above, is more targeted. When activated, this toggle prevents the Project and associated metadata from being included in Manifold’s Directory feed, which is aggregated alongside content from other Manifold instances at [https://manifoldapp.org/directory](https://manifoldapp.org/directory).

If you engage the toggle above (Exclude from OAI-PMH), there is no reason to also engage this one. The former setting includes the Directory feed in its scope. However, if you want to prevent a specific Project (or Journal Issue) from appearing in the directory, while still having it in the other OAI-PMH feed sets, this toggle is how you achieve that.

This setting is an opt-out proposition. By default, a Project’s metadata is included in the Directory set.

Learn more about the [Directory set](../administering/oai-pmh.md#directory) on our OAI-PMH feed page.

#### Featured

Readers can limit the listings on the [Projects](../using/manifold_library.md#projects) page to Featured Projects using the **Featured Projects** filter, which makes featuring a way to showcase Projects to readers who may not otherwise see them. By default, new Projects are *not* set to be featured.

The Featured Project toggle also serves as as filter for [Project Collections](../backend/project_collections.md).

#### Finished

The Finished toggle is a means to indicate that a Project is no longer actively iterating. When toggled on, Manifold will show the Project's published date rather than its last updated date in lists. When the switch is off, Manifold will show when the Project was last updated.

#### Standalone Mode

By default, Manifold presents Projects within the context of a library of titles. Standalone Mode provides an alternative, so that you can selectively remove specific Projects from library and search views and allow the Projects to function instead as microsites that can be linked to directly from an existing web presence (c.f., [Disable Library Views](../administering/configuring/properties.md#disable-library-views)).

When a Project is offered in Standalone Mode, the Project header is replaced with a more minimal standalone header that persists down the page on scroll. The Project’s title and subtitle are integrated into the standalone header and serve as clickable links that redirect to the Project landing page.

The default setting for new Projects is for Standalone Mode to be **Disabled**. In that state, the Project appears in the library context, is indexed with other library Projects by Manifold’s search engine, and appears with the standard Project header.  

When Standalone Mode is **Enabled**, the Project still appears in library contexts and searches but will render in Standalone Mode when the following suffix is appended to the Project’s URL:

```
?mode=standalone
```

If standalone mode is **Enforced**, that Project can only be viewed in Standalone Mode regardless of from where a user is coming to the Project. Projects that are enforcing Standalone Mode are removed from all of the instance’s library views.

The following behaviors can also be expected when a Project is in Standalone Mode: the standalone header will respect whether the Project hero is set to light or dark mode, search in the Project is scoped to the Project, the reader menu only includes a link to the Project, and Project subpages for individual Resources or Resource Collections show the standalone header with no breadcrumbs.

#### Top Bar Text

The top bar is a thin, customizable band that serves as a means to contextualize a Manifold page for readers in relation to a larger mission.

Text entered in this field appears in the top bar for the specific Project, superseding the top bar text entered by those with Administrator credentials on the Theme Settings page.

The Top Bar color and display parameters are only configurable for users with Administrator credentials from the Theme Settings page. If this field is left blank, the Top Bar settings for the Project will default to the instance-wide settings.

The Top Bar is *not* required for standalone Projects; it is highly configurable and can used on a project-by-project basis or it can be used in conjunction with standalone Projects settings or generally across the entire instance.

At present the Top Bar does not support Markdown formatting.

#### Top Bar URL

The top bar functions as a clickable link. The URL entered here will serve as the link target to any user who clicks on the top bar. As with the Top Bar Text above, the value entered here will supersede the input from the Theme Settings page.

#### Disable Public Annotations and Comments

When this local setting is toggled on, users will not be able to pin public annotations to any Text that is a part of this specific Project. *This does not prevent users from annotating Texts in this Project entirely.* Users will be able to leave annotations in the context of a reading group of which they are a member—and viewable to other members of that group—or as a private annotation, viewable only to the user.

Because of that, someone who doesn't have an account, or someone who is logged in as a Reader, won't see annotations on any Text in the Project so long as this toggle is engaged. The exception would be Readers who are members of reading groups: they will be able to see annotations that have been left in the context of those reading groups. 

While this setting is engaged, it will not possible to convert a private annotation into a public one, and public reading groups will function as if they were private ones.

To learn how to disable public annotations globally across an entire Manifold instance, instead of locally for specific Projects, see the [Properties Settings](../administering/configuring/properties.md#disable-public-annotations-and-comments).

Likewise, that section describes how to further limit the annotation functionality by disabling reading groups across an entire instance. When publishers disable both public annotation and reading groups globally, users will only be able to leave private annotations they alone can see.

## Layout

Project landing pages are highly customizable and modular. This level of control is achieved through the use of **Content Blocks**—distinct containers that render Project materials in blocks that span horizontally across the visual space of Project homepage.

There are seven different kinds of Content Blocks available in the system: Hero, Markdown, Metadata, Recent Activity, Resources, Table of Contents, and Texts. The Hero block is required of every Project and is anchored immediately below the menu bar. All other content blocks are optional and can be arranged as desired below the Hero block. Projects can contain multiple Markdown, Table of Contents, and Texts blocks, while the Metadata, Recent Activity, and Resources blocks can only appear once.

To add a block to your Project’s layout, you can drag and drop the block’s tile from the Blocks section to the Layout section. You can do the same by focusing on the block with your keyboard and pressing the space bar and then arrow keys to arrange it. Or you can click on the plus sign button on the right of the tile.

For those Projects that evolve, new blocks can be added and existing ones can be deleted, hidden, edited, or rearranged. Deleting a block permanently removes the block and its content from your Project. Hiding a block retains the block and its content but no longer displays it on the frontend for readers to see. 

The delete and hide buttons appear in two spaces: in the Layout view and in a block’s details drawer. The delete button appears as a trashcan; the hide button an icon of an open eye. When hidden, the eye icon will appear with a slash through it. To un-hide a block, click on the crossed-out eye icon.

You can edit a block’s content by selecting the pencil icon to the right of the block's hide button, which will open a drawer from the right with all the blocks details. To rearrange where the block appears on the Project homepage, select the reordering button, which appears as two horizontal lines, beside the pencil icon with your mouse or keyboard and move it up and down. On a keyboard this is done by focusing on the reordering button with the tab key and selecting it with the space bar, followed up the arrow keys to choose to an option to move it up or down in the list.

All content blocks are contextual relative to whether or not a Project is configured for restricted access (see [Access](../backend/projects.md#access)). Using the **Access** dropdown in a blocks details pane, when and for whom this block will appear can be configured. If the default setting, **Always Visible**, is selected, the block will be visible on the Project landing page for all who arrive there, whether they have accounts on the instance or not. When **Visible Only When Authorized** is chosen, only those who (1) have accounts on the instance, (2) are logged in, and (3) have secured the necessary entitlements to access the Project will see the Content Block. Conversely, if **Visible Only When Unauthorized** is selected, the block will display only for those users who don’t have specific entitlements to the Project or aren’t logged in to their accounts.

:::note Content Block Error Messages
Most Content Blocks include a few decision points about what, or how, to render material in the block. When Manifold needs more information from you to display a block, the system will show an alert that only Project managers can see. This warning appears as an exclamation mark icon in both the backend and on the forward-facing landing page.
:::

### Hero Block

The Hero block announces to readers what the Project is about and who is behind it. It can be as basic or as involved as the material requires. Controls to adjust the appearance of the Hero block are contained within the block’s **Description + Images** and **Calls-to-Action** submenus.

Listings from the [**People** sidebar](../backend/projects.md#people) appear in the Hero as well to describe a Project’s authorship. Only Authors will appear with an associated avatar image, and then only in cases when there are fewer than three Author listings, so as not to clutter the available space. Contributors will be named but will never display with an avatar.

#### Description + Images

This menu opens up as a drawer from the right of the screen where you can adjust the fundamental aspects of the block: 

The **Dark Mode** toggle adjusts the background color of the blade from the default light gray to slate gray. When a Project is in Standalone Mode and **Dark Mode** is engaged, the standalone header links will change from gray to the instance’s Accent Color (see [Theme Settings](../administering/configuring/theme_settings.md#accent-color)).

If any descriptive text was included when the Project was first created, it will appear in the **Description** field. This field supports basic Markdown syntax and allows users to add or edit the Project description that appears in the Hero block.

The **Background Image** displays behind the content of the Hero block as a means to enhance the visual identity of a Project. When a Project is shared socially, the Background Image is included, encoded as the OpenGraph image.

<Spec
    title="Background Image Specs"
    items={[
        { key: "Width", value: "1280 px" },
        { key: "Height", value: "800 px" },
        { key: "Format", value: defaultImageFormats },
    ]}
/>

The **Cover Image** appears over the right side of the Hero block and can be used to show a book or custom cover associated with the Project. If no Cover is present, as is the case with new Projects, the system will automatically display the **Project Thumbnail** in the space where the Cover would be.

<Spec
    title="Cover Image Specs"
    items={[
        { key: "Dimensions", value: "The system will automatically resize your image to fit the available space. For best results, the smallest side shouldn’t be any less than 600 pixels." },
        { key: "Format", value: defaultImageFormats },
    ]}
/>

The field for **Image Credits** renders attributions for the Background or Cover images beneath the Cover image. This field accepts basic Markdown syntax.

:::info Adding Alt Text to Your Images
When a Background or Cover Image is added to this drawer, fields labeled Background Image Alt Text or Cover Image Alt Text appear. With these fields you can associate a brief plain-text description of the background or cover image that will be announced to readers using Assistive Technology. Benetech’s DIAGRAM Center site, “[How to Describe Images](https://poet.diagramcenter.org/how.html)” is a good reference for learning how to craft alt text. We generally recommend that alt text not exceed 150 characters (including spaces).
:::

#### Calls-to-Action

Using the **Calls-to-Action** menu, you can add links and buttons to the Hero block that direct and encourage readers to perform certain actions within or outside of the system.

The menu interface is arranged into four columns that indicate how your call-to-action will render: as a square button or as a simple text link, whether it will show beneath the Project’s description on the left or under the Cover image on the right.

Atop each column is a button that will create a call-to-action in the fashion described by the button text. Existing calls-to-action can be transformed from one kind to another: by selecting the horizontal reordering bars with your mouse or keyboard (via the tab key and space bar) calls-to-actions can be rearranged within their existing column or moved to another one.

Calls-to-action are contextual relative to whether or not a Project is configured for restricted access. **Start Reading** and **Table of Contents** calls-to-action will always appear in the Hero, though only those users with the appropriate credentials will be able to follow them to their intended target. **Link** and **Download** calls-to-action have visibility settings that allow you to configure whether or not they always appear or appear for specific users based on their access entitlements.

When creating a new call-to-action, a drawer will slide open from the right and prompt you for a title, a type, and then what the call-to-action should relate to. The title for any call-to-action will render as the button or link text in the Hero.

<Tabs
  groupId="calls-to-action"
  defaultValue="link"
  values={[
    {label: 'Link', value: 'link'},
    {label: 'Start Reading', value: 'start'},
    {label: 'Table of Contents', value: 'toc'},
    {label: 'Download', value: 'download'},
  ]}>

<TabItem value="link">

Links point to any content, either hosted on Manifold or remotely, that can be described with a URL.

The **Visibility** field in the Link configuration drawer allows you to determine when this element will appear in the Hero: for all users, only for users who have an entitlement to the project, or only for those users who ***do not*** have an entitlement.

</TabItem>

<TabItem value="start">

The Start Reading action directs readers to a specific Project Text in the Manifold Reader. Using the **Link to Text** dropdown, you can select which Text the call-to-action points.

Manifold will use the metadata within the selected Text to determine what section of the Text the Reader will open to:

For EPUB3s, the landing page is set in the `toc.xhtml` file, within the guide section. The file associated with the `bodymatter` attribute will be where the Reader opens.

```html
<li>
  <a epub:type="bodymatter" href="fileName.xhtml">Title Page</a>
</li>
```

The opening page for an EPUB2 is described in the `content.opf` file between the in `<guide>` tags. The file associated with the entry containing the `text` attribute is where the Reader will open.

```html
<reference type="text" title="Title Page" href="fileName.xhtml"/>
```

For Manifest ingests, the Reader opens to the section associated with `start_section: true` in the `manifest.yml` file.

Texts loaded as standalone documents will open at the very beginning of the content.

The Start Reading call-to-action does not have any visibility settings and will always display in the header. If a Project is set for restricted access, only users with entitlements to the Project will be able to follow the action to its target Text.

</TabItem>

<TabItem value="toc">

A Table of Contents actions opens a specific Text in the Manifold Reader to the Text’s table of contents. Using the **Link to Text** dropdown, you can select which Text the call-to-action points.

Of the Text formats that Manifold supports, only EPUBs have the means to specify a particular section as being its table of contents. Selecting the Table of Contents action for Texts that **were not** ingested in the EPUB format will create an action that is no different than selecting the Start Reading action.

For EPUB3s, the contents section is set in the `toc.xhtml` file, within the `<guide>` tags. The file associated with the `toc` attribute will be the section that the Manifold reader will open.

```html
<li>
  <a epub:type="toc" href="fileName.xhtml">Contents</a>
</li>
```

The contents section in an EPUB2 is likewise set in the `content.opf` file within `<guide>` tags. Again, the file associated with the entry containing the `toc` attribute will be where the reader opens.

```html
<reference type="toc" title="Table of Contents"  href="fileName.xhtml"/>
```

The Table of Contents call-to-action does not have any visibility settings and will always display in the header. If a Project is set for restricted access, only users with entitlements to the Project will be able to follow the action to its target Text.

</TabItem>

<TabItem value="download">

The Download action delivers a file of your choosing to a reader’s device (e.g., a PDF or EPUB).

The **Visibility** field in the Download configuration drawer allows you to determine when this element will appear in the Hero: for all users, only for users who have an entitlement to the project, or only for those users who ***do not*** have an entitlement.

</TabItem>

</Tabs>

### Markdown Block

The Markdown Block is so named because it accepts Markdown-formatted input. As such, it is also quite versatile. Remotely hosted images, audio, and video can be referenced and rendered in the Block using standard HTML embed codes. Likewise, different attributes can be defined with inline, internal, or external stylesheets. 

Use the optional **Admin title** field to tell Markdown Blocks apart. The title, of up to 100 characters, appears beside the block in the project’s **Layout** view, so you can find and reorder blocks without opening each one. Readers never see it.

In the **Style** section, users can select how the block renders: the **Normal** and **Shaded** radio buttons determine if the Block has a white and gray background, respectively.

### Metadata Block

The Metadata Block displays information about the Project on the landing page among other content blocks. The metadata that is shown in the block comes directly from the Project’s [**Metadata** menu](../backend/projects.md#metadata) and cannot be directly modified in this view.

### Recent Activity Block

The Recent Activity block displays the six most recent activity records for a Project. Activities show as tiles indicating when Texts, or Resources were added to the Project. When a tile is selected it will change the view, opening to the specific Text or Resource chosen. If a Project contains more than six activity records, the block will display a button that links to the full, paginated list of activity in a view of its own.

Use the [**Activity** menu](../backend/projects.md#activity) to manage the records that display in this block.

### Resources Block

The Resources Block displays, as clickable tiles, individual resources or resource collections associated with the project. This block is highly customizable, with options to configure the block’s title, description, as well as which and in what order resources display for readers.

The block’s title can be modified using the **Title** field, and a description that will display beneath the title on the project landing page can be added using the **Description** field. The **Description** field accepts Markdown formatting, so it is possible to include italics, bold, and links in this space.

When the **Show All Collections** toggle is enabled, this block will list each of the Project’s Resource Collections on the project landing page, along with a link to view all of the Resource Collections in a view of their own. When toggled off, users can use the **Show Specific Collections** dropdown to select specific Collections for display. Collections can be manually reordered from this view using the horizontal grab bars to the right of the Collection’s name.

The **Show Resources in Addition to Collections** toggle allows you to select individual resources to display beneath any collections you have set to appear on the project landing page. By default this toggle is in the off position. When activated, the system will provide a dropdown labeled **Show These Resources** that allows you to select up to ten resources that will show on the project landing page. As you select resources, they will appear in a list below the dropdown. You can remove items in that list using the **Remove Selection** button, which displays as crossed lines, or reorder the resources in the list using the horizontal grab bars.

All of the options in this view can be adjusted with only a keyboard, tabbing to the element and activating it with the space bar. The horizontal grab bars, when selected with the keyboard, will display a new dropdown giving you options to move the element up or down within the list.

:::note How do I get Resources to appear in this view?
It is not possible to add resources to a project from this view. This is merely how you adjust how resources that are already loaded into the system display in the Resources block on the project landing page.

Use the [**Resource**](../backend/resource.md) and [**Resource Collections** menus](../backend/resource_collections.md) to add and manage individual Resources and Resource Collections, respectively. Once you have done so, they will be available for selection in this view.
:::

### Contents Block

The Table of Contents Block renders the navigational table of contents for a specific Project Text, with each listing functioning as a link to that section in the Manifold Reader. The system populates this block using the source Text’s navigational hierarchy or header structure.

This block has a number of different configuration options: The **Title** field allows you to customize the name of the block. The **Text** dropdown lists all the Texts loaded to the Project. The TOC of the selected Text will render in the block. Even if there is only one Text loaded to the Project, the editor still needs to actively select it from the dropdown. The **Depth** field determines how many nested contents levels will be revealed. Toggling the **Text Title** field on will add the title of the selected Text beneath the title of the block.

<Spec title="Where Manifold Sources a Text’s Navigational Contents">

| Text Ingest Format                         | Navigational File |
| ------------------------------------------ | ----------------- |
| EPUB3                                      | `tox.xhtml`       |
| EPUB2                                      | `tox.ncx`         |
| Manifest Ingest                            | `contents.yml`    |
| HTML, Markdown, MS Word (DOCX), Google Doc | Header structure  |

</Spec>

### Texts Block

The Text Block displays Project Texts as individual entries in a list. The block can be configured to include author names, subtitles, system dates, descriptions, and cover images for each list entry. It is also possible to configure which Texts appear in the block by category (see [Texts](../backend/texts.md#text-categories)):

The title of the block as a whole can be customized using the **Title** field. Text entered in the **Description** field, likewise, refers to the block generally and sits below the block’s title on the Project homepage.

When the **Show Author Names?** toggle is engaged, the block will include the names of the first six Makers (top to bottom) with an author role from each Text’s [People menu](../backend/texts.md#people). There is no means to also include those Makers who have different roles in this block.

The **Show Subtitles** toggle tells the system to include each Text’s subtitle beside their main title in the block.

When the block is configured to **Show Dates**, the system displays the publication date associated with the Text..

In the Text block, uncategorized Texts are treated differently from those that are categorized. When **Show Uncategorized Texts** is toggled on, uncategorized Texts will appear beneath a header reading “Uncategorized,” regardless of whether you have the “Show Category Labels” toggle active.

In the active state, the **Show Descriptions** toggle displays Text descriptions as abstracts for each listing in the block (see [Properties](../backend/texts.md#description)).

Each Text listing in the block appears beside a default thumbnail image of stacked paper. That thumbnail is replaced by the image stored in the Text record’s [Cover image field](../backend/texts.md#cover) when **Show Cover Images** is toggled on.

The **Show Category Labels** field works in conjunction with the way Texts are grouped in the [Texts menu](../backend/texts.md#text-categories). When this setting is active active, Texts that are grouped within a category (except those grouped as “Uncategorized”) will be listed beneath a header displaying the category name.

Likewise, the **Categories** dropwdown also plays off how Texts are grouped in the Texts menu. Only texts nested within the selected categories will appear in the block. The options below the dropdown provide the means to add or remove all categories in bulk, as well as reorder how they will appear to readers (by default they will show in the same order as they appear in the Texts menu).

## Access

The Access sidebar provides controls for who can modify or read specific Projects on a Manifold instance. Settings are categorized along two different trajectories: Editor Permissions and Project Entitlements.

Editor Permissions are oriented around collaboration and granting backend access to particular users on a limited basis. In more technical terms these are “scoped roles,” versus the “global roles” described in the [Users section](../backend/users.md).

Project Entitlements, on the other hand, limit who can read and engage with a Project on the frontend. 

### Editor Permissions

The **Grant editor permission** button opens a drawer from the right side of the screen with a dropdown menu and three switch toggles that configure Project-specific permissions for individual users. These “scoped” permissions give users the ability to view or edit specific Projects in ways they wouldn't otherwise be able to with their existing [user role](../backend/users.md#user-roles).

The **Select User** dropdown lists all of the instances Users. The dropdown functions as both a search bar and drowpdown list to more easily find specific Users. Whichever User is selected will be granted permissions to the project based on which of the following toggles are activated.

The **Can Modify Project** option grants the user the ability to edit all aspects of the Project, except extend similar permissions to other users. Users who are scoped this permission can also modify or delete Maker records associated with the Project. When this option is selected a badge reading “Project Editor” will be appended next to the user’s name.

When users with this permission log into Manifold, a button reading **Editor Mode** or **Admin Mode** will appear for them in the Manifold menu bar and they will be able to view and edit this Project or Journal issue in the backend, even if they normally would not have access to the Manifold backend.

As with the **Can Modify Project** option, if the **Can Modify Resource Metadata** toggle is engaged, the user will be able to access and edit the Project in the Manifold backend; however they will have a more limited view of the Project. They will only be able to access the Project’s **Texts**, **Resources**, and **Resource Collections** sidebars. Users with this permission will be able to ingest or create new texts in the system, modify existing texts, as well as add new resources, adjust existing ones, and collect them into new or existing resource collections. When this option is selected, the user’s name will appear in the listings with a “Project Collaborator” badge.

For users who have also authored Project content, the **Is a Project Author** toggle grants them the ability to view and annotate the Project from the frontend when it’s in Draft status. When the User engages with Texts within the Project, the system will differentiate their annotations and highlights with a pink color and display an “Author” badge in the annotation drawer. Users who are *only* scoped this role will *not* have access to the Manifold backend.

After a Permission has been extended, the User’s name will be listed in this view, providing a means to edit or delete the permission associated with their account.

### Project Entitlements

The controls in this section provide a means to restrict access to a specific Project on the frontend to individual Users or particular Reading Groups. By default all Manifold Projects are openly accessible. To change the default so that all publications are restricted, see the [Properties Settings](../administering/configuring/properties.md#restrict-access-to-all-projects) section.

On landing pages, restricted-access Projects display an alert indicating the Project is only available to those Users who have an entitlement to it. Attempts to access Project content will redirect Users without the necessary entitlements back to the top of the Project’s landing page with a notice that reads “Only authorized users may access this project.”

#### Restricting Access

Selecting the **Configure Access Restrictions** button expands the restrictions menu, making available options to toggle the Project’s access settings and notice statements.

When **Project Access is Restricted** is toggled on, only Users who have credentials to edit the Project in the backend or Users who have who have entitlements to the Project or are members of a Readings Group that has an entitlement will be able to access the Project’s content from Manifold’s frontend. This means all users on the instance who log in with Administrator, Editor, or Marketeer credentials can access restricted Projects.

This setting has implications for the Calls-to-Action events that are configured to appear in the Hero block: **Link** and **Download** can be set to appear always, only for authorized users, or only for unauthorized users. See the [Hero section](../backend/projects.md#hero-block) for more.

When a Manifold instance is configured to restrict access to all Projects this toggle will read as **Project is Open** instead of **Project Access is Restricted**. In that state, the toggle make the Project openly available, without need for any special entitlements.

#### Restrictions Messaging

When someone arrives at an access-restricted Project without an entitlement, they will be shown a warning message below the Project Hero. The message is made up of a header and body, which can be customized in the **Restricted Access Notice Header** and **Restricted Access Notice Body** fields respectively. The defaults will read as 

> **Access to this project is restricted.**
> 
> Only users granted permission may view the project’s texts, resources, and other content.

#### Adding and Deleting Entitlements

Below the **Configure Access Restrictions** menu are a search bar, a **Create entitlement** button, and a listing of the Project’s entitlements.

The search bar makes it possible to sort through existing and past entitlements. Entitlements can be revoked individually using the delete button, shown as a trashcan button, associated with each listing. Each entitlement records also carries a tag to indicate the current status of the permission: Active, Expired, or Expiring Soon.

Users who have been granted an entitlement to the project through their membership in a [User Group](../backend/user_groups.md) will also appear in the list here, with a tag indicating which group is providing the permission. For users who have secured an entitlement through a User Group, there is no option to remove their entitlement from this view. For those users, the delete button is replaced with an edit button, showing as a pencil, which directs to the detail page for the User Group that granted the entitlement.

The **Create entitlement** button opens up the Grant Entitlements panel from the right where new entitlements are created: An entitlement will be provided to the User or Reading Group selected from the the **Who is the Entitlement For** dropdown. By default an entitlement does not have an expiration date. If one is desired, an expiration date for the entitlement can be saved to the **Expiration** field in the year-month-day format or by choosing a date from the provided calendar. The field also accepts human-readable strings (e.g., “in three days,” “in two months,” “in one year”). Entitlements for Reading Groups remain in effect for the individual members of the group for the duration of entitlement and so long as they remain a part of the group. When an expiration date is set, the entitlement will expire at midnight of the day entered here, according to the clock of wherever the server is hosted. When the **Expiration** field is left blank, the entitlement is understood to have no term limit.

Existing entitlements cannot be modified, only deleted. However, Users, Reading Groups, and User Groups can have multiple entitlements. If an entitlement record doesn’t align with current expectations, a new entitlement can be granted with new terms.

:::note Securing an Entitlement
Transactions that warrant an entitlement occur outside of the system: a student signs up for a class, a teacher invites the student to a Reading Group that has an entitlement to a specific Project; a reader purchases access to a Project via a publisher’s website, the publisher manually grants that reader’s account access to that Project.
:::

## People

The Project’s **People** sidebar lists the [Maker Records](../backend/makers.md) associated with the Project or Journal Issue as a whole, versus those who contributed to individual Texts within the Project. Each Text within a Project also has it’s own People sidebar, which is described in the [Texts section](../backend/texts.md#people).

Records listed here display on the Project’s landing page, in the Hero block beneath the title. In the Hero block, both the name of the Maker and their roles show in the order they appear in this view (top to bottom).

That said, Manifold does not automatically populate listings in this view, even if you’ve added a Text to your project from which Manifold could recognize names meant to be its authors or contributors. Manifold does not assume that the author or contributor of an individual Text need also be listed as an author or contributor to the overall Project.

To add a Maker Record to a Project, select the **Add Contributor** button beneath the **Manage Contributors** heading. When you do so, a drawer will slide open from the right with two type-ahead dropdowns and an empty list.

The first dropdown, labeled **Maker**, makes available all the Maker records in the system for selection. If you cannot find the Maker you are looking for, you will need to add it to the system from the [Makers interface](../backend/makers.md). The second dropdown, **Roles**, allows you to select one or more roles that should be associated with the Maker you’ve chosen. Perhaps the same person contributed an introduction and an afterword. Or someone was both compiler and artist. When you select a Role from the second dropdown it appears as a list item below in the order they were selected. Roles cannot be reordered through this interface, however you can remove roles by selecting the **Remove Selection** button next to the role that appears in the shape of an X. Once you click the **Save** button, the Maker record will be listed in the primary viewing pane.

:::info Author Roles in Library Views
The first three listings (from top to bottom) that have an author role will appear below the Project or Journal issue thumbnail in library views. If there are more than three Makers in this space with an author role, they will be noted in library views with “et al.”
:::

Each Maker record listing includes the name of the Maker, all their associated roles, and buttons to **Edit**, **Delete**, or **Reorder** the listings:

- The **Edit** button, which appears toward the right side of the listing as a pencil icon, opens a drawer from the right where you can add and remove roles that are associated with the Maker.
- The **Delete** button, depicted as a trashcan icon, removes the Maker record’s association with the Project. When you delete a Maker record from a Project, the Maker record itself is not altered or removed from the system. Instead the record is simply no longer associated with the Project.
- The **Reorder button**, shown as a pair of horizontal bars, can be used to **Reorder** Maker records. The reordering bars respond to clicking and dragging with your mouse or by focusing on them with your tab key and pressing the space bar on your keyboard. When selected with the space bar, a menu appears that gives you options to move the corresponding element up or down in the list. The order of Makers in this view (top to bottom) is the order in which they will appear in a Project or Journal Issue’s Hero block.

:::note Roles Aren’t Sticky
It is important to note that roles assigned here are project specific. If you assign an editor role to a Maker in this space, that role is only applied in the context of the project at hand and is not tied to the source Maker record. Thus a person can be an editor of one project and an artist on another.
:::

## Texts, Resources, and Resource Collections

Like Projects, Text and Resources represent fundamental concepts of Manifold and are each treated in their own respective sections: see [Texts](../backend/texts.md), [Resources](../backend/resource.md), and [Resource Collections](../backend/resource_collections.md).

## Activity

The **Activity** menu displays Project events that render as tiles in the Recent Activity block. Events are created when a new Project is created and when new Texts and Resources are added to it. From this view, you can search for events and filter results by the kinds of activity (e.g., Text Added, Project Created).

Events can be individually removed from a Project by selecting an event’s delete button, shown as a red trashcan icon in the lower right of a tile.

## Metadata

The **Metadata** sidebar provides an array of metadata fields, based on [DublinCore](https://www.dublincore.org/specifications/dublin-core/dcmi-terms/), which apply to the Project as whole and display in the [Metadata content block](../backend/projects.md#metadata-block).

*All* of the metadata fields in this view support Markdown formatting with the exception of the **DOI** field.

For detailed definitions of each metadata field, see the [Metadata reference section](../backend/metadata.md).

Project Metadata entered in this view is included in the BagIt archive when a Project is exported. See the [Exports](../backend/projects.md#exports) section for more about how to export content for digital preservation.

Metadata can also be associated with individual Texts or Resources. See the [Texts](../backend/texts.md#metadata) and [Resources](../backend/resource.md#metadata-sidebar) sections to better understand how metadata works for those elements.

## Exports

From this view, individual Manifold Projects are exported to a preservation agency or digital repository. Before a Project can be exported, the pathway between Manifold and the receiving location first needs to be configured (see [Export Targets](../administering/configuring/export_targets.md)).

The **New Project Export** lists all the pre-configured locations to which a Project can be exported. When one has been selected, the **Export Project** button will begin the process of packaging and transferring the Project to the repository.

During the export process, all of a Project’s Texts are transformed into individual EPUB files and collected with the Project’s Resources and metadata. Those materials are then gathered into a ZIP archive that is structured according to the [BagIt specification](https://github.com/jkunze/bagitspec). This process will function regardless of whether or not individual Texts within the Project have been toggled to **Enable EPUB** (see [Texts](../backend/texts#header)).

It is not possible to export distinct components of a Project. The feature, as it is presently crafted, only allows the export of all a Project’s components as an interrelated whole.

However, Projects can be exported multiple times, to the same or different locations. When an export has completed it will be listed with a date stamp, the delivery location, the package’s size, and a **Success** badge. The download button, designated by a downward-facing arrow, appears only for the most recent export, and will deliver a copy of the export package to your device.

<Tabs
  groupId="export"
  defaultValue="in"
  values={[
    {label: 'What’s Included in the Export?', value: 'in'},
    {label: 'What’s Not Included?', value: 'out'},
  ]}>

<TabItem value="in">

- All of a Project’s Texts, converted to the EPUB format
- All of a Project’s Resources
- Metadata for the overall Manifold Project, each individual Resource, and for each Text
- General inventory files specific to the Bagit specification

</TabItem>

<TabItem value="out">

- Annotations
- Comments
- Highlights
- Content blocks and descriptive information contained within them
- Indication of where Resources were placed in Texts
- Associations with Reading Groups or Project Collections

</TabItem>
</Tabs>

#### Troubleshooting

Once an export has triggered, the screen *will not* automatically update. To determine if a export has been successful or not, manually refresh the window. The export speed depends on many factors; the larger the Project, the longer the time to complete the process.

You can get a general sense of the running background processes from the Sidekiq interface available at `/api/sidekiq`, off of the instance’s landing page, e.g.,

```
https://edge.manifoldapp.org/api/sidekiq
```

If an export fails, contact your local IT agents to authenticate against the target FTP host. Performing standard network debugging protocols to ensure Manifold can access the server will be the best first steps to take in such a case.

:::info Don't See the Exports Sidebar?
Only users with Administrator or Editor credentials are able to export Projects. When Users with other roles access the Project in the backend, the **Export** menu will not be visible.
:::

## Log

The Log itemizes the history of a Project in a paginated view. Changes to Project fields, Texts, and Resources, including the nature of the change, who made it, and the date on which the change was made are listed with links to corresponding User accounts and Project materials.