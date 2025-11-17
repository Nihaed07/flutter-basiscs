import React from "react";

// Modern Developer Portfolio - Single File React Component (Tailwind CSS)
// Place your photo and CV in the public folder as:
// /public/nihad-removebg-preview-Picsart-AiImageEnhancer.png
// /public/autoCV__1_.pdf

export default function Portfolio() {
    const social = {
        github: "https://github.com/Nihaed07",
        linkedin: "https://linkedin.com/in/nihad-ali-v-352a73367",
        email: "mailto:nihaed2853@gmail.com",
        phone: "tel:+917558002853",
    };

    const skills = [
        "Flutter",
        "Dart",
        "Firebase",
        "Responsive UI",
        "State Management",
        "REST APIs",
    ];

    const projects = [
        {
            title: "WASH-IN",
            desc: "A web + mobile solution for vehicle wash shops — scheduling, monitoring and management.",
            tech: "Flutter, Firebase, REST",
            demo: "https://some-link.com",
        },
    ];

    const education = [
        { title: "BCA, Calicut University", date: "2022 - 2025" },
        { title: "Class 12 (Computer Science), Rahmania HSS", date: "2020 - 2022" },
    ];

    return (
        <div className="min-h-screen bg-gradient-to-b from-black via-gray-900 to-gray-800 text-gray-100 antialiased">
            <div className="max-w-5xl mx-auto p-6">
                {/* Header / Hero */}
                <header className="flex flex-col md:flex-row items-center gap-6 md:gap-10">
                    <div className="w-36 h-36 md:w-44 md:h-44 rounded-2xl overflow-hidden ring-1 ring-gray-700">
                        <img
                            src="/nihad-removebg-preview-Picsart-AiImageEnhancer.png"
                            alt="Nihad Ali V"
                            className="w-full h-full object-cover"
                        />
                    </div>

                    <div className="flex-1">
                        <h1 className="text-3xl md:text-4xl font-semibold">Nihad Ali V</h1>
                        <p className="text-indigo-300 mt-1">Flutter Developer</p>

                        <p className="mt-4 text-gray-300 max-w-xl">
                            Creative and detail-oriented Flutter Developer focused on delivering
                            smooth, responsive mobile experiences. Passionate about clean code,
                            practical UI and building products that users love.
                        </p>

                        <div className="mt-6 flex flex-wrap gap-3 items-center">
                            <a
                                href={social.github}
                                target="_blank"
                                rel="noreferrer"
                                className="inline-flex items-center gap-2 px-4 py-2 bg-gray-800/60 backdrop-blur rounded-lg hover:scale-105 transform transition"
                            >
                                <svg className="w-5 h-5" viewBox="0 0 24 24" fill="none">
                                    <path
                                        d="M12 .5a12 12 0 00-3.8 23.4c.6.1.8-.3.8-.6v-2.2c-3.3.7-4-1.6-4-1.6-.5-1.4-1.2-1.8-1.2-1.8-1-.7.1-.7.1-.7 1.1.1 1.7 1.2 1.7 1.2 1 .1 1.6-.8 1.6-.8.9-1.6 2.2-1.2 2.7-.9.1-.8.4-1.2.7-1.5-2.6-.3-5.3-1.3-5.3-5.8 0-1.3.5-2.4 1.2-3.2-.1-.3-.5-1.5.1-3.1 0 0 1-.3 3.2 1.2a11 11 0 015.9 0c2.2-1.5 3.2-1.2 3.2-1.2.6 1.6.2 2.8.1 3.1.8.9 1.2 2 1.2 3.2 0 4.5-2.7 5.5-5.3 5.8.5.5 1 1.3 1 2.6v3.9c0 .3.2.7.8.6A12 12 0 0012 .5z"
                                        fill="currentColor"
                                    />
                                </svg>
                                GitHub
                            </a>

                            <a
                                href={social.linkedin}
                                target="_blank"
                                rel="noreferrer"
                                className="inline-flex items-center gap-2 px-4 py-2 bg-gradient-to-r from-indigo-600 to-indigo-500 rounded-lg hover:scale-105 transform transition"
                            >
                                LinkedIn
                            </a>

                            <a
                                href="/autoCV__1_.pdf"
                                target="_blank"
                                rel="noreferrer"
                                className="inline-flex items-center gap-2 px-4 py-2 border border-gray-700 rounded-lg hover:bg-gray-700/40 transition"
                            >
                                Download CV
                            </a>
                        </div>
                    </div>
                </header>

                {/* Main grid */}
                <main className="mt-10 grid grid-cols-1 md:grid-cols-3 gap-8">
                    {/* Left column */}
                    <section className="md:col-span-2 space-y-8">
                        {/* Projects */}
                        <div>
                            <h2 className="text-xl font-semibold">Highlighted Projects</h2>
                            <div className="mt-4 grid grid-cols-1 sm:grid-cols-2 gap-4">
                                {projects.map((p) => (
                                    <article
                                        key={p.title}
                                        className="bg-gradient-to-b from-gray-900/60 to-gray-900/40 p-4 rounded-xl border border-gray-800 shadow-lg transform hover:-translate-y-1 hover:scale-101 transition"
                                    >
                                        <h3 className="font-semibold text-lg">{p.title}</h3>
                                        <p className="text-gray-300 mt-2 text-sm">{p.desc}</p>
                                        <p className="mt-3 text-xs text-indigo-300">{p.tech}</p>

                                        <div className="mt-4 flex items-center gap-3">
                                            <a
                                                href={p.demo}
                                                target="_blank"
                                                rel="noreferrer"
                                                className="px-3 py-2 bg-indigo-600 rounded-md text-sm"
                                            >
                                                View demo
                                            </a>
                                            <a
                                                href={social.github}
                                                target="_blank"
                                                rel="noreferrer"
                                                className="text-sm underline"
                                            >
                                                Source
                                            </a>
                                        </div>
                                    </article>
                                ))}
                            </div>
                        </div>

                        {/* About / Skills */}
                        <div className="bg-gray-900/40 p-6 rounded-xl border border-gray-800">
                            <h2 className="text-xl font-semibold">About</h2>
                            <p className="text-gray-300 mt-3">
                                I am a creative and detail-oriented Flutter Developer with hands-on
                                experience building cross-platform apps for Android & iOS. I value
                                clean architecture, responsive UI, and performant apps.
                            </p>

                            <h3 className="mt-6 font-medium">Skills</h3>
                            <div className="mt-3 flex flex-wrap gap-3">
                                {skills.map((s) => (
                                    <span
                                        key={s}
                                        className="px-3 py-1 text-sm bg-gray-800/50 rounded-md border border-gray-700"
                                    >
                                        {s}
                                    </span>
                                ))}
                            </div>
                        </div>

                        {/* Experience */}
                        <div className="bg-gradient-to-r from-gray-900/40 to-gray-900/20 p-6 rounded-xl border border-gray-800">
                            <h2 className="text-xl font-semibold">Experience</h2>
                            <div className="mt-4 space-y-3 text-gray-300">
                                <div>
                                    <div className="flex items-center justify-between">
                                        <div className="font-medium">Intern (Flutter) at Softronics</div>
                                        <div className="text-sm text-gray-400">2025</div>
                                    </div>
                                    <div className="text-sm mt-1">Hands-on internship focusing on Flutter app development and UI improvements.</div>
                                </div>
                            </div>
                        </div>
                    </section>

                    {/* Right column */}
                    <aside className="space-y-6">
                        <div className="p-5 rounded-xl bg-gray-900/30 border border-gray-800">
                            <h3 className="font-semibold">Education</h3>
                            <ul className="mt-3 text-gray-300 space-y-2">
                                {education.map((e) => (
                                    <li key={e.title} className="text-sm">
                                        <div className="font-medium">{e.title}</div>
                                        <div className="text-xs text-gray-400">{e.date}</div>
                                    </li>
                                ))}
                            </ul>
                        </div>

                        <div className="p-5 rounded-xl bg-gray-900/30 border border-gray-800">
                            <h3 className="font-semibold">Languages</h3>
                            <div className="mt-2 text-sm text-gray-300">
                                Malayalam — Fluent<br /> English — Basic<br /> Hindi — Basic
                            </div>
                        </div>

                        <div className="p-5 rounded-xl bg-gray-900/30 border border-gray-800">
                            <h3 className="font-semibold">Hobbies</h3>
                            <div className="mt-2 text-sm text-gray-300">Sports, Finding new things</div>
                        </div>

                        <div className="p-5 rounded-xl bg-gradient-to-r from-indigo-600/10 to-indigo-500/6 border border-gray-800">
                            <h3 className="font-semibold">Contact</h3>
                            <div className="mt-3 flex flex-col gap-2 text-sm">
                                <a href={social.email} className="underline">nihaed2853@gmail.com</a>
                                <a href={social.phone} className="underline">+91 7558002853</a>
                            </div>
                        </div>
                    </aside>
                </main>

                <footer className="mt-12 pb-6 text-center text-sm text-gray-500">

                </footer>
            </div>
        </div>
    );
}
