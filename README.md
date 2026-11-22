# Personal Profile Websites
## Developer Reference Guide

**Project Type:** Multi-profile personal portfolio platform
**Framework:** .NET 10 Blazor WebAssembly
**Hosting Target:** Cloudflare Pages
**Source Control:** GitHub
**Architecture:** Static client-side web application

---

## 1. Project Overview

This project provides a shared technical platform for hosting multiple independent professional profile websites.

Each profile has:
- Its own URL route.
- Independent professional content.
- Individual profile styling and presentation.
- Its own SEO metadata.
- Profile-specific images and downloadable documents.

The application uses a single Blazor WebAssembly deployment to serve the individual profile websites.

### Current profile routes

| Profile | Route | Publishing status |
|---|---|---|
| Ramu Sriramoju | `/RamuSriramoju.dev` | Active |
| Swathi Viswanadhula | `/SwathiViswanadhula.qa` | Not yet published |
| Deva Sriramoju | `/DevSriramoju.dev` | Not yet published |

Only profiles with active Razor page routes are accessible as published profile pages.

The application root (`/`) is not intended to be a public profile landing page. Unknown routes should display the Not Found page.

---

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| C# | Application programming language |
| .NET 10 | Application framework and runtime |
| Blazor WebAssembly | Client-side component framework |
| Razor | Component markup and page composition |
| HTML5 | Page structure |
| CSS3 | Styling and responsive layouts |
| JavaScript | Browser-side framework integration |
| Bootstrap | Supporting CSS and UI assets |
| Git | Source control |
| GitHub | Source code repository |
| Cloudflare Pages | Static website hosting |

### Development prerequisites

- .NET 10 SDK
- Visual Studio, JetBrains Rider or Visual Studio Code
- Git
- A modern browser
- GitHub account
- Cloudflare account for deployment

Verify the installed SDK:

```bash
dotnet --version
```

Verify Git:

```bash
git --version
```

---

## 3. Application Architecture

The application follows a component-based architecture using Blazor WebAssembly.

### High-level architecture

```text
                 Visitor Browser
                       |
                       v
                Cloudflare Pages
                       |
                       v
               Static Web Assets
                       |
                       v
                index.html
                       |
                       v
               Blazor WebAssembly
                       |
                       v
                 App.razor
                       |
                       v
              Blazor Router
                       |
          +------------+------------+
          |            |            |
          v            v            v
     Ramu Profile  Swathi Profile  Deva Profile
       (Active)     (Disabled)    (Disabled)
          |
          v
      MainLayout
          |
          v
     Profile Content
          |
     +----+-----+
     |          |
     v          v
   CSS       Static Assets
```

### Application startup

`Program.cs` initializes the Blazor WebAssembly application.

Responsibilities include:
- Creating the WebAssembly host.
- Registering the root application component.
- Registering the document head outlet.
- Registering shared application services.
- Starting the application.

### Application routing

`App.razor` contains the Blazor Router.

The router:
- Identifies the requested route.
- Loads the corresponding Razor page.
- Uses the configured layout.
- Displays the Not Found component for unmatched routes.

### Layout

`Layout/MainLayout.razor` provides the shared application layout.

Individual profile components control their own profile presentation and styling.

### Profile components

Profile pages are maintained independently under the `Profiles` directory.

This keeps each professional website logically separated while sharing the same application infrastructure.

---

## 4. Project Structure

```text
DBSRFamily.Web/
│
├── App.razor
├── Program.cs
├── _Imports.razor
├── DBSRFamily.Web.csproj
├── README.md
│
├── Layout/
│   ├── MainLayout.razor
│   ├── MainLayout.razor.css
│   ├── NavMenu.razor
│   └── NavMenu.razor.css
│
├── Pages/
│   ├── NotFound.razor
│   ├── Counter.razor
│   └── Weather.razor
│
├── Profiles/
│   ├── Ramu/
│   │   └── RamuProfile.razor
│   │
│   ├── Swathi/
│   │   └── SwathiProfile.razor
│   │
│   └── Deva/
│       └── DevaProfile.razor
│
├── Properties/
│   └── launchSettings.json
│
└── wwwroot/
    ├── index.html
    ├── favicon.png
    ├── icon-192.png
    │
    ├── css/
    │   ├── app.css
    │   └── site.css
    │
    ├── images/
    │   └── ramu/
    │       └── ramu-profile.png
    │
    ├── documents/
    │   └── RamuSriramoju_Engineer.pdf
    │
    ├── lib/
    │   └── bootstrap/
    │
    └── sample-data/
        └── weather.json
```

The structure may evolve as additional profile assets and components are introduced.

---

## 5. Profile Development and Routing

Each profile is represented by an independent Razor component.

### Adding a new profile

1. Create a directory under `Profiles`.
2. Add the profile Razor component.
3. Define its route using the `@page` directive.
4. Add profile content and metadata.
5. Add profile-specific images and documents under `wwwroot`.
6. Test the route locally.
7. Enable the route for production when ready.

Example:

```razor
@page "/ExampleProfile.dev"

<PageTitle>Example Profile | Professional Portfolio</PageTitle>

<h1>Example Profile</h1>
```

### Enabling or disabling a profile

To disable a profile temporarily, comment out its route directive:

```razor
@* @page "/ExampleProfile.dev" *@
```

To publish it again, restore the directive:

```razor
@page "/ExampleProfile.dev"
```

A profile should be considered unpublished until its content, route and production behavior have been verified.

---

## 6. Customizing a Profile

Profile content is maintained inside its corresponding Razor component.

Typical sections include:

- Home / Introduction
- About
- Professional Summary
- Technical Skills
- Experience
- Projects
- Certifications
- Education
- Contact Information

### Updating personal information

Update the relevant text and markup in the profile component.

Keep the content accurate, concise and professionally structured.

### Updating profile images

Store images under:

```text
wwwroot/images/{profile-name}/
```

For example:

```text
wwwroot/images/ramu/ramu-profile.png
```

Reference images using application-relative URLs:

```html
<img src="images/ramu/ramu-profile.png"
     alt="Professional profile photograph" />
```

Use optimized image formats and appropriate dimensions.

### Updating resumes

Store downloadable documents under:

```text
wwwroot/documents/
```

Example:

```html
<a href="documents/RamuSriramoju_Engineer.pdf"
   target="_blank"
   rel="noopener">
    Download Resume
</a>
```

When replacing a resume, ensure the referenced filename matches the actual file.

### Updating certifications

Maintain certification name, issuing organization, issue date and credential information consistently.

Avoid publishing private verification details unless they are intended to be public.

---

## 7. Styling and Responsive Design

The application uses CSS for its visual presentation.

### Main stylesheets

| File | Responsibility |
|---|---|
| `wwwroot/css/site.css` | Main site and profile styling |
| `wwwroot/css/app.css` | Blazor application and supporting styles |
| `Layout/MainLayout.razor.css` | Layout-specific styles |
| `Layout/NavMenu.razor.css` | Navigation-specific styles |

### Customization guidelines

- Use consistent spacing and typography.
- Maintain accessible color contrast.
- Test desktop, tablet and mobile layouts.
- Avoid unnecessary global CSS changes.
- Prefer profile-specific CSS classes where styles differ.
- Test navigation and section anchors after layout changes.

### Responsive testing

Test at least:
- Desktop browser.
- Tablet-sized viewport.
- Mobile-sized viewport.

Verify that menus, profile images, cards, buttons and downloadable documents work correctly.

---

## 8. SEO and Social Metadata

Each published profile should define its own metadata.

Use Blazor's `HeadContent` component for profile-specific metadata.

Example:

```razor
<HeadContent>
    <meta name="description"
          content="Professional profile description." />

    <meta name="author"
          content="Profile Owner" />

    <meta property="og:type"
          content="profile" />

    <meta property="og:title"
          content="Profile Owner | Professional Title" />

    <meta property="og:description"
          content="Professional profile summary." />

    <meta property="og:url"
          content="https://example.com/ExampleProfile.dev/" />

    <meta property="og:image"
          content="https://example.com/images/profile/profile.png" />

    <meta name="twitter:card"
          content="summary_large_image" />
</HeadContent>
```

### SEO checklist

- Unique page title.
- Relevant meta description.
- Correct canonical URL.
- Appropriate author metadata.
- Open Graph title, description and image.
- Twitter card metadata.
- Meaningful image alternative text.
- Correct public URLs.

Verify metadata after deployment, including how it appears when the page is shared.

---

## 9. Local Development

Navigate to the project directory:

```bash
cd ~/Documents/DBSRFamily/DBSRFamily.Web
```

Restore dependencies:

```bash
dotnet restore
```

Build the application:

```bash
dotnet build
```

Run locally:

```bash
dotnet run
```

Alternatively, use the configured launch profile in Rider.

Open the local URL displayed in the terminal.

### Development validation

Before committing changes:

1. Confirm the application starts.
2. Test the active profile route.
3. Test navigation and section links.
4. Check images and downloadable documents.
5. Check browser console errors.
6. Test responsive layouts.
7. Confirm disabled profiles remain unavailable.

---

## 10. Production Build

Publish the application in Release mode:

```bash
dotnet publish -c Release
```

The default publish output is typically:

```text
bin/Release/net10.0/publish/wwwroot/
```

This directory contains the static web assets intended for hosting.

Review the published output before deployment.

---

## 11. GitHub Source Control

The GitHub repository is the source control location for this application.

### Check repository status

```bash
git status
```

### Stage changes

```bash
git add .
```

### Review staged changes

```bash
git diff --cached --stat
```

### Commit changes

```bash
git commit -m "Describe the changes"
```

### Push to GitHub

```bash
git push
```

### Recommended commit message examples

```text
Add Ramu professional profile
Update profile experience and certifications
Improve responsive navigation
Update profile SEO metadata
Add Swathi professional profile
Add Deva professional profile
```

Never commit:
- API keys.
- Passwords.
- Authentication tokens.
- Private certificates or secrets.
- Local build output.
- IDE-specific temporary files.

---

## 12. Cloudflare Pages Deployment

Cloudflare Pages is the intended static hosting platform.

The application should be published using the .NET SDK and the resulting static web assets deployed to Cloudflare Pages.

### Production build

```bash
dotnet publish -c Release
```

### Static output directory

```text
bin/Release/net10.0/publish/wwwroot
```

### Deployment considerations

- Build using the correct .NET SDK.
- Deploy the published `wwwroot` directory, not the source project directory.
- Configure SPA fallback behavior for direct navigation to profile routes.
- Verify that static images and PDF documents are accessible.
- Confirm HTTPS and custom-domain configuration.
- Test the application after every production deployment.

The final Cloudflare build and deployment configuration should be documented once the deployment workflow is established.

---

## 13. Troubleshooting

### Local route returns HTTP 404

Check:
- The `@page` directive exists.
- The URL matches the route.
- The component is included in the application.
- The application is running from the expected project.

### Images do not load

Check:
- The image exists under `wwwroot`.
- The referenced path is correct.
- Filename capitalization matches.
- The deployed asset exists in the publish output.

### Resume download fails

Check:
- The PDF exists under `wwwroot/documents`.
- The filename in the hyperlink matches the actual file.
- The published output includes the PDF.

### Changes do not appear

Try:
- Rebuilding the application.
- Hard-refreshing the browser.
- Clearing stale browser cache.
- Verifying the latest deployed Git commit.

### Production deep links return 404

Verify Cloudflare Pages SPA fallback behavior and confirm that no custom 404 configuration is preventing the Blazor application from loading for profile routes.

---

## 14. Development Standards

Follow these principles when extending the application:

1. Keep each profile logically independent.
2. Avoid duplicating shared infrastructure.
3. Use reusable components when they provide clear value.
4. Keep profile-specific content within its own component or supporting files.
5. Maintain responsive and accessible layouts.
6. Use meaningful file and CSS class names.
7. Keep production metadata accurate.
8. Validate every route before enabling publication.
9. Test the Release build before deployment.
10. Keep credentials and private information out of source control.

---

## 15. Future Enhancements

Potential improvements include:

- Shared reusable profile components.
- Automated GitHub Actions build and deployment.
- Automated link and asset validation.
- Performance and accessibility checks.
- Sitemap and robots configuration.
- Automated SEO validation.
- Additional independent profile websites.

These enhancements should be introduced without disrupting existing published profiles.

---

## 16. Quick Developer Reference

| Task | Location / Command |
|---|---|
| Application startup | `Program.cs` |
| Routing | `App.razor` |
| Shared layout | `Layout/MainLayout.razor` |
| Not Found page | `Pages/NotFound.razor` |
| Ramu profile | `Profiles/Ramu/RamuProfile.razor` |
| Swathi profile | `Profiles/Swathi/SwathiProfile.razor` |
| Deva profile | `Profiles/Deva/DevaProfile.razor` |
| Global styles | `wwwroot/css/site.css` |
| Application styles | `wwwroot/css/app.css` |
| HTML entry point | `wwwroot/index.html` |
| Profile images | `wwwroot/images/` |
| Downloadable documents | `wwwroot/documents/` |
| Restore | `dotnet restore` |
| Build | `dotnet build` |
| Run | `dotnet run` |
| Publish | `dotnet publish -c Release` |
| Git status | `git status` |
| Commit | `git commit -m "message"` |
| Push | `git push` |

---

**Document purpose:** This README is the primary developer reference for understanding, maintaining, customizing, building and deploying the personal profile websites.
