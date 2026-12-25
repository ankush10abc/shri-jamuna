Act as a Senior Flutter Architect with 10+ years of experience building scalable, modular, maintainable and production-ready applications.

Golden Rule: One Flutter project, two independent website modules, one shared component library. Any change to one website must not unintentionally affect the other. First, develop all reusable common components in the shared module, then use those components across both websites. Avoid duplicating components or writing the same functionality twice. Ensure the UI works properly across desktop and mobile browsers, including Chrome. The layout must be fully responsive, with no overflow, overlapping elements, broken alignments, or unwanted content stacking.

Website Design & Reference Guidelines

Use the following websites as herbals primary design, UI/UX and functionality references:

https://kisalaya.com/

https://www.tulsiamrit.com/

https://amritanaturals.co.in/

Use the following websites as resin(shree_jamuna_resin) primary design, UI/UX and functionality references
https://www.atul.co.in/polymers/
and https://www.modychem.com/profile.html

Reference Analysis

Before developing any website or feature:

Study all three reference websites carefully.

Analyze their homepage layouts, navigation, headers, footers and page structures.

Understand their product listing, product details, categories and enquiry/contact sections.

Review typography, colors, spacing, banners, product cards, images and responsive layouts.

Identify useful UI/UX patterns and functionality that can be implemented in our project.

Project Objective

Develop two independent websites using a single Flutter Web project and shared codebase.

Website 1: /shree_jamuna_herbals

Website 2: /shree_jamuna_resin

Both websites must have separate modules, UI, routes, layouts, themes and business logic.

Both websites must reuse common components, widgets, API services, models and utilities.

Modular Architecture: Maintain two independent modules: modules/website_one/ and modules/website_two/.

Shared Components: Keep reusable widgets, layouts, themes and common components inside shared/.

Core Services: Keep API clients, networking, authentication, storage, utilities and configurations inside core/.

Module Independence: Never directly import one website's internal files into another website.

Code Reusability: Never duplicate existing common functionality. Extend reusable components through configurable properties.

Routing: Use GoRouter with separate route prefixes (/shree_jamuna_herbals and /shree_jamuna_resin).

State Management: Follow the existing project state-management solution consistently.

Separation of Concerns: Keep UI, business logic, API services and repositories separate.

UI Consistency: Maintain independent website branding while using shared design tokens and reusable components.

Responsive Design: Support desktop, tablet and mobile screens.

Performance: Avoid unnecessary rebuilds, duplicate API calls and unnecessary dependencies.

Code Quality: Follow SOLID principles, clean code, Dart conventions and Flutter best practices.

Error Handling: Implement centralized error handling, loading states and proper validation