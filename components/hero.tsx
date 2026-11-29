"use client"

import Link from "next/link"
import { GradientText } from "./effects/GradientText"
import HoverUnderline from "./effects/HoverUnderline"
import OrgName from "./effects/OrgName"

export default function Hero() {
  return (
    <section className="flex flex-col text-left pt-8 space-y-6">
      <div>
        <h1 className="text-3xl md:text-4xl font-semibold">
          <GradientText>Bruce Wang</GradientText>
        </h1>
      </div>

      <p className="text-base text-foreground leading-8">
        I study computer science at{" "}
        <OrgName
          src="/waterloo_logo.png"
          alt="UWaterloo"
          name="UWaterloo"
          href="https://uwaterloo.ca"
        />
        .
        <br />
        <br />
        This winter, I&apos;ll be joining{" "}
        <OrgName
          src="/gimletlogo.jpeg"
          alt="Gimlet Labs"
          name="Gimlet Labs"
          href="https://gimletlabs.ai/"
        />
        {" "}as a Member of Technical Staff Intern working on multi-silicon inference systems.
        <br />
        <br />
        Previously, I was a Member of Technical Staff Intern at{" "}
        <OrgName
          src="/mercor_no_bg.png"
          alt="Mercor"
          name="Mercor"
          href="https://mercor.com"
        />
        , where I worked on post-training evals for frontier labs, including RL environments, sandbox
        orchestration, verifiers, QC pipelines, and the annotation platform.
        <br />
        <br />
        Before that, I was a Software Engineering Intern at{" "}
        <OrgName
          src="/plato_logo.png"
          alt="Plato"
          name="Plato"
          href="https://plato.so"
          logoWrapperClassName=""
        />
        , where I worked on synthetic data pipelines for computer-use RL
        environments.
        <br />
        <br />
        Feel free to reach out to me on{" "}
        <Link
          href="https://linkedin.com/in/brucewang15"
          target="_blank"
          rel="noopener noreferrer"
          className="font-bold text-black dark:text-white"
        >
          <HoverUnderline>linkedin</HoverUnderline>
        </Link>{" "}
        or by{" "}
        <Link
          href="mailto:b225wang@uwaterloo.ca"
          className="font-bold text-black dark:text-white"
        >
          <HoverUnderline>email</HoverUnderline>
        </Link>{" "}
        to chat.
      </p>
    </section>
  )
}