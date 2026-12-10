Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932888;
	b=4rF/fhxnvTMZJ5JAzJAKi5A+G2Pgvl5zjNMYvjIiaKGI986K5bhewXzzOjba863XdCa7
	 7cMr9+6VlJqytvOVZt9TknM23Zn6ufZvyKVcihSROLVl5bnPaYNa6zVZGUynn4HKHSDNS
	 YrH3k+CPTjNd6y6rWmcXxq708MR+39mB+YY/RiShwSf2KabO9l/6UNoLgNjcSEGlnwwkn
	 2sy1u/u5x42aYxPuxny0P7iQXjwY5jogsDJcU5dRdnpHS6x1BqNl0ZfxUI1kuUEsvlN2x
	 gchV0PHY5sKB6FybHNQzrc4dNOn+yd6mh3eqdhIm6G2FqL63rxY/CRUe+C2lS5FJKVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=wp87O8Lbjz0sSA7Dn2eeECUDDcs6XvuSlaLknyjim9U=;
	b=afUp+Frs7SudCs+XBD6mnKRki/Tdko3nM7J2nO6C/QDtUoEn5Bm2/WcUjOiTCjjWw9kW
	 A/xtZQGBHbTk/t6V208dqpfXsxcplJd8nknWKYdB5dhBU2VseyJX5jA4hbZ9BgKo4aa3a
	 d8ZwLOSQFt/o2X/ZbuIwNV0YgnZ/e+cY6BTJ5sqtS9NwIhMFUgbQ8bT3NNKQ768L+jaQf
	 QTv9dHVSiWTArtYF5ccITNNd0sFybAv1j1a8vUn07iqC4K4YZTQJp3bzNZ+LPVhHk+uOE
	 0ec+3DZycd/mPGuFIHvX+mMg2fxMEzsrO0sRBconHM8d+PE0XJvy8NGWZcdo5BIzFOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gD7+wP8y;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2568660A2603
	for <google-soc@lists.linux.dev>; Thu, 10 Dec 2026 20:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2568660A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gD7+wP8y
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3869f03af6aso105691eec.1
        for <google-soc@lists.linux.dev>; Thu, 10 Dec 2026 12:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796932883; x=1797537683; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wp87O8Lbjz0sSA7Dn2eeECUDDcs6XvuSlaLknyjim9U=;
        b=gD7+wP8ybFFZBysSXOwOp/aVxNmfBUi4wQDYW1sGy+yIjN21jAp+gZv2Zd+71OWzPK
         S79WcqBgd+kACuPH3sKQ+TQ+iunzlq1Kl0w0cshGUt9p0UQP9cJa4LEfn2962xA9CC0a
         dx7sNB0xXUDiO/54Rk23dkGrakkwZg2IM9GrQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932883; x=1797537683;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wp87O8Lbjz0sSA7Dn2eeECUDDcs6XvuSlaLknyjim9U=;
        b=FSpIh/tP0Zwoz2YEEkTA8N+ZLv8B9BOPgQ/lvG6kD15JXyFsXuTqjkr3Hw5M7nM6r9
         JH7PR2maFdP0v4EKdIlY0wai6xmAfycy+5HhK46qUi+9FqeUcr9dhCPixpLN3FMZyDMv
         DXZ+zRwJ2+OBkikI0yNGES8/0XkhEk73Zq5qYeUoNBO0Fi/+ubys/P5UyMtQ/bh7P4RU
         74o7v161A7Um9ZKS6AyBkbfWn4X4mzqsGRYMRotOnjjJjxyCxINuANiLjunkfRS1rUu5
         2OpM+uAoNsS4mrjghrAmsSvidkE3Ph4vkgcxV44oddKdrpnY/8Z5F9JkC8mgUdWvg1R4
         zlJQ==
X-Forwarded-Encrypted: i=1; AL+hErGn/bK352f5ypoVoGy7tWg8CViH2NnasSiJyK/v7cKs4ApxgxdHidO2yyq2/boG/6+Gl1CoHQfXCuHm@lists.linux.dev
X-Gm-Message-State: AB4q+uFf8bp/KJ+mgMl21rle9cNmpHSdBHUbc8xjEf95Ka8FhfE1zrLr
	OY79UK4Ol7rgd5S+yRPN5zYkgkqMpyn/nZxIyWvwvSs5n6sq9DZ280LPhqooaev5JA==
X-Gm-Gg: AZFdTZfUjV6RsdROYYPgjdsY/H8AZgGE5x3BM5Gr5n6+pCKXMjyrX+O/UyVNIiB0Auk
	MYf03Jlzt5xHkMefAWvBu+HYxAxCTKeh7cJeH1MN+/ca12j9vhRJukP/UAY7IXaVYljCkB7wESz
	UzPHwa67LQpcjZ8UnxXfiqnfBdptq1TrT1/B/N4xPUxadLlqGCMlPfy1yQCUA6+qoxRvjHDD5z5
	M7il4KIUFka6FRfdAcXGGyuZn0fa8o6H7bFGNA5/IAyjOte9/Ct+pKCCqFz+rrdnzmegwQCkhKm
	U74VEYx8CN1fV4ZB7aDg6kYnBcH4Hpzz0jKrpRGQD9mxorbapN90NHxW4df0HZJ9RHl5ZuovsmG
	CjFMa8eERvqoVS60srtNCq+/KEhBxV1dQgP4OhZoa8mQmc51hD1KuspSqLiK9NUk7ggMqUQblbG
	fN0O42OrBPQ5xBSjzxmQxhzQdvdE5e+XYClPlhq4y1WupsvktmqaNv0HNdlTBylVJ7Vg08mLz5m
	xyJQx0SZre3AOIVG+OtQPolOqmBqY0saYVM+gK5rA/KLRt1xH/cxSwrEGoFAj1Zp7x+VwcAVWm7
	QtUOY4uCH25TUo0hiuDnw0HZ+WkyDt64w0ehUfssbkW1ANe4SXueCtdBfMAiijpG1lo=
X-Received: by 2002:a05:7300:e9d7:20b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389e39d6331mr104863eec.6.1796932883087;
        Thu, 10 Dec 2026 12:01:23 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:d84b:4b09:234b:50f])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-389e3589289sm379396eec.18.2026.12.10.12.01.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 12:01:22 -0800 (PST)
Date: Thu, 10 Dec 2026 12:01:20 -0800
From: Brian Norris <briannorris@chromium.org>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Radu Rendec <radu@rendec.net>,
	Jakub =?utf-8?B?R8WCb3dhY2tp?= <jglow@google.com>,
	linux-clk@vger.kernel.org, Douglas Anderson <dianders@chromium.org>,
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
	Mariano Marciello <mmarciello@google.com>,
	google-soc@lists.linux.dev
Subject: Re: [PATCH v2 3/9] pmdomain: google: Add CPM power-domain driver
Message-ID: <axsFEJe0WMpfkRtH@google.com>
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>

Hi Ulf,

On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> On Wed, Nov 25, 2026 at 1:07 AM Brian Norris <briannorris@chromium.org> wrote:
> >
> > The Central Power Manager (CPM) is a co-processor on the Google Tensor
> > SoCs, as used on Pixel phones. Among other features, CPM manages most of
> > the power domains on these SoCs. We talk to the CPM over a pair of
> > mailboxes, and we hide many of these details beneath a
> > cpm_send_message() API.
> >
> > Tensor SoCs consist of various regions called Subsystem Wrappers
> > (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> > interfacing with the Local Power and Clock Manager (LPCM) associated
> > with each SSWRP. Thus, the power-domain mapping tends to consist of a
> > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> > complicated enough we simply expose a single "power domain ID" in the
> > device tree binding, and figure out the rest of the details by per-SoC
> > tables.
> >
> > Most of the complexity in this driver is in the hardware tables, and the
> > mappings between domains.
> >
> > Because it may be useful both for reviewers familiar with the downstream
> > Linux support for these devices, or for future developers looking at
> > adapting/improving/adding further features later on, it's worth noting
> > some major deviations from the downstream drivers:
> >
> >  * Use auxiliary_bus. The whole CPM-interface structure was reworked for
> >    upstream Linux, so rather than a bunch of DT nodes and platform
> >    devices, most/all CPM services are simply instantiated as auxiliary
> >    devices from the CPM driver, and share the same CPM DT node.
> >
> >  * As a corollary to the DT restructuring: we eliminate the use of
> >    per-domain DT nodes. Downstream DTs would describe each power domain
> >    as its own node (with #power-domain-cells = <0>), and a variety of
> >    custom DT properties ("irq-safe", "always-on"). These are all encoded
> >    in the driver's per-SoC tables instead, and devices simply use a
> >    single cell (power domain ID) to refer to which domain they use.
> >
> >  * Use devm more heavily
> >
> >  * Drop 'no-auto-resume' feature. This was a Pixel optimization to avoid
> >    excessive power-on latency during system resume. It required unsound
> >    overrides to basic genpd functionality. I assume it should be
> >    replaced by more aggressive use of direct-complete eventually.
> >
> >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
> >    downstream.
> >
> >  * Drop debugfs test helpers
> >
> >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during system
> >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to the
> >    SSWRP_AOC domain. This domain is for an "Always On Compute" subsystem
> >    on the SoC, but it also can be powered off temporarily for reset or
> >    similar. Any drivers for this component should simply manage its
> >    wakeup status properly, to ensure it stays "on" in the appropriate
> >    system suspend states.
> >
> > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > ---
> >
> > Changes in v2:
> >  * Move pmdomain per-SoC info from .h to .c file
> >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> >  * Restructure pmdomain SoC tables for simplicity and readability
> >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
> >    ...)


> > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdomain/google/cpm-power-lga.c
> > new file mode 100644
> 
> [...]
> 
> > +static const struct cpm_power_domain_desc lga_pm_domains[] = {
> > +       [PD_SSWRP_AOC] = {
> > +               .name = "sswrp-aoc-pd",
> > +               .type = CPM_PD_LPB,
> > +               .lpb_id = LPB_ID_AOC,
> > +               .flags = GENPD_FLAG_ACTIVE_WAKEUP,
> > +               .on_at_init = true,
> > +       },
> > +       [PD_AOC_CORE] = {
> > +               .name = "aoc-core-pd",
> > +               .type = CPM_PD_LPCM,
> > +               .lpcm_id = LPCM_GENPD_SSWRP_AOC,
> > +               .subdomain_id = SUB_AOC_CORE,
> > +               .on_at_init = true,
> > +               .parent_id = PD_SSWRP_AOC,
> 
> I think it's better to model the PM domain hierarchy properly with
> separate PM domains/genpds.

To be clear, I think I'm already doing this? See how cpm-power.c
registers all domains (pm_genpd_init()) and then for those with
.parent_id, locates the proper parent and calls
pm_genpd_add_subdomain().

> Moreover, we have generic power domain DT
> bindings to use to describe parent/childs domains, I think it would be
> better to use them rather than hard coding them here.

May I ask: why? It feels like this complicates things (see below), and
I'm not sure where it really reduces hard coding or makes things more
flexible -- we need fairly large tables of fixed per-SoC details in
either case, but now we need to split them across DT and driver, and
avoid any mismatches.

Is the main advantage in utilizing shared registration code (at the
expense of a more complex DT binding)?

> Please see the power-domains-child-ids DT property along with the
> genpd of helper function of_genpd_add_child_ids().

I'm not sure if I understand your full suggestion, so I'd like to map
out what I'm interpreting, and see whether the implications make sense.

For the DT: it currently looks like:

	cpm: power-controller {
		compatible = "google,lga-cpm";
		#power-domain-cells = <1>;
		#clock-cells = <1>;
		...
		// potentially future additions, where CPM may control
		// an external PMIC or other components:
		pmic {
			...
			regulators { ... };
			...
		};
	};

I think you're essentially requesting:

	cpm: system-controller {
		compatible = "google,lga-cpm";
		#clock-cells = <1>;
		...
		cpm_pd: power-controller {
			// does this need its own 'compatible' ?

			#power-domain-cells = <1>;
			power-domains = <&cpm_pd PD_SSWRP_AOC>, /* ~21 more entries */ ...;
			power-domains-child-ids = <PD_AOC_CORE>, /* ~21 more entries */ ...;
		};

		// potentially future additions, where CPM may control
		// an external PMIC or other components:
		pmic {
			...
		};
	};

Notably, this requires a new node because I do not want 'cpm' to have
its own 'power-domains' property -- doing so would create ambiguity for
the other functions within this multi-device (i.e., it would appear to
be describing domains that should also attach to the clock controller,
reset controller, irqchip, ...).

Is this structure what you're looking for?

If so:

This adds a little complication to clock handling. CPM clocks have a
dependency on power domains. This is easily expressed today, where
clocks come from the same 'cpm' node and can simply look up their known
firmware-ID -> PD-ID mapping directly on the same node. Now, they need
to find the 'cpm_pd' subnode for this. Doable, but would require
teaching multiple drivers to memorize the 'power-controller' subnode
name or some similar scheme. Is this what you'd like to see?

(Or alternatives that seem worse: expose each clock as its own node,
solely to attach 'power-domains' properties to them.)

For of_genpd_add_child_ids(): because these will be self-referential /
intra-provider children, it requires that we expose PDs
(of_genpd_add_provider_onecell()) before linking the parents properly
(of_genpd_add_child_ids()). That seems dangerous, and a regression from
the current driver proposal. (We could possibly special-case
'parent_args.np == np', but this gets messy if you start assuming
genpd_xlate_onecell()... If I'm going this route, I'll see if I can fix
this.)

Let me know your thoughts, and I can try to prep v3.

Regards,
Brian
