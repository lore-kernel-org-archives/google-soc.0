Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034735;
	b=BNZoWuGVY9LyAqyw8tbhVaNdIvYTkOTUNOMeHmzy/PcW2BfrNDEhITA10qnjIxL947zw
	 6b758m9Rs9cmSu38bq5aH6s6HhJ3Ld6ic/iDOKl/DGokDxiCs901mRet0WMepEwGdCOdO
	 4CNlZxbBq8whIjYgJ722Y+dheyj2iYO5VPta9d2UBNeDrOQTu00xPAz6mGb34lER3l7mj
	 zAquYsiNWvEQ6081TGuYzjjspOJy/7cElxPcPaz9e9mVTD9vtpNdXMzYoFYYuipV+r/r4
	 frlnC6N/QbajtyM4mdkCLZvACFnbMeIgXs4khnrnw5mK6iyFW91Vnbap4NXH0oDEAhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=hOx+dM1+/U8TZbktRgg1wL5nTUJ8R8/4fwklhYIWtvc=;
	b=ae6NXLCM1ix0auZBsSXF/0tIC4yIeufVmLOwpETF5SQO2YLbdfAeJpaT3We5CjjcP195
	 nffDkNY0z2Blkz7YHiSZccM1QRgEQX+ngYLqCztJbaPq6v3qDP6rdm/tPSqa5vE2aO1Nf
	 lObbEidcAGgqDp6m7F8n1l75G0idTxBvhsWOgUsawXkDGEtkVZ2NQ4QjP9rAdDisnqirX
	 VjtZ9oZIJdJzZk53UJfsnxQ8OBt9q9+4hy/Z8cbaDD5jZwrjmhrVFuTYS1aO0Wwm5tQeC
	 hU0hN9UTE1gOseFwAcOA3DVgXkQfFk/f23TNM8BQc5bznVfmbwpFthhNo/CheHPErdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ca0aJIxq;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D77606A31A
	for <google-soc@lists.linux.dev>; Sat, 12 Dec 2026 00:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ca0aJIxq
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3029465c88.1
        for <google-soc@lists.linux.dev>; Fri, 11 Dec 2026 16:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797034734; x=1797639534; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hOx+dM1+/U8TZbktRgg1wL5nTUJ8R8/4fwklhYIWtvc=;
        b=ca0aJIxqTxL+RGCJ/guhKIksS0RaYreSQdWKw+qBrivy0miF/fUcUcT4NdTt4s4wdI
         j0DJibIzTtI6jeJ8pdx6OCDuujJLGGqagqYhvd76u8qbdiZweC0XcEogSKxgE9LifQ38
         SDiT+ySzlX+Ho3jVmeSfKg98hytwH8AYodQiE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034734; x=1797639534;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hOx+dM1+/U8TZbktRgg1wL5nTUJ8R8/4fwklhYIWtvc=;
        b=OpftnZABrMpwAhVwZ8voy715ji44EAkgyij7Vo8KKnxcSMiVBLbnQELvBAcqm57hhy
         vTC9jHBxQe8jzldVmwe4w3DGYV/Cbh68GTwKNe20/HLUfCyLTei470NVAdJzN0EnLuOy
         MEbTcJRiaRORnrFMasBQ6HlHyxQLMwA0nTMSby5iqD4hhu2GBIAgsDMcM0PSaBd4hhzM
         IKmZxpUGmVuiDwzQie+f+gt2Q4lbnPfubrzQCCsfYL3QKsjcPDNz7ePVcdkwfr9vsUXz
         6RdZE2ab87anSXB3DGzQKMIuvHqBk0cj/HoRgfB8/I+U7Y2zRN+6EGK8U5LlRqJ/pgt7
         lf5Q==
X-Forwarded-Encrypted: i=1; AL+hErFgKQGpmugbKL77sOrNmDBA92DOZCN/EkbHOH2UmDEwF+gn/pVYItl0F1brSH+Uzk9MZPVIhvwDIcWC@lists.linux.dev
X-Gm-Message-State: APuU4Z9KFFAXcftVlfGyqUEupHOSVFqsI3QFMCcCJdukLIJi3fC/r4jJ
	YLo/qV2FHzT3Zyrk6NW3y8VT2S0Fw0+ak3ilDgTfXI/csLKso/pkIX33GqMyf0OMLg==
X-Gm-Gg: AZFdTZdNixhOKyS5oiD/rmyLY5NpmeMTfT0ZR8xqYo6I66ViGFGLYGve3UMIKl5TzQZ
	bdeqBoyfbOfRgryOnOYh8KueaTviye+5p8R4k/fq3sX2dk76cKpWDBN23aFVfTPGf54NGxGHbNc
	Z4Mebm2aTTIF/lNTPIFtifWAI98Akk7DX7Gp1PBNAYmbU9yZyFTgBRmUj7LzxCUGBEtcNTb9Kgd
	Xqw8AjF1QXLPMfsfmfIN1y+t7LQVV/55uFJ6EDoi7+F22smShjXmxtuIs9I8mHQm+bZS1bo/jz4
	uEOO81KDAr9lZfjmy3i+xmg+C3lUB17792YRLxpAnIUsOVgv8hg0skcv1iCMEfBUftKG2DKi+J1
	+P6zVLV5uPemNemRN9PH809QAdcufVAG6TagJiNtDAiBtoDSbqqIohHA4U1t0ZNBsjr2BMbdsh8
	YfT9A/tR8NLLHECaa76o9JqcYhORzLeTQ866GYxKRUqZTpHETQLEW+6yCpD2E9gwxU03WO8xIOV
	Gw+gv/KuGFwYCnELh90Yfhcpug/l53R5qbUlNodNa58HfVHhFZdfm9s4NtXcwu/10VBRVAHGrD9
	2yzk5DYcpUR+UTXlKLhYoLqfn7L1sBHV021fsT5OuN8GS7h5oaQlNc0gSK1nyy7qKaPHwN+avdY
	9nTZag+9xY2xOZw==
X-Received: by 2002:a05:701b:2406:b0:1b2:559b:67ed with SMTP id a92af1059eb24-1b621bd190emr256146c88.26.1797034734065;
        Fri, 11 Dec 2026 16:18:54 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:216c:74e7:c388:89e3])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b622068077sm707194c88.2.2026.12.11.16.18.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 16:18:53 -0800 (PST)
Date: Fri, 11 Dec 2026 16:18:51 -0800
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
Message-ID: <axyS6z5thLT99u0h@google.com>
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
 <axsFEJe0WMpfkRtH@google.com>
 <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>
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
In-Reply-To: <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>

Hi Ulf,

On Fri, Dec 11, 2026 at 11:55:19AM +0100, Ulf Hansson wrote:
> On Thu, Dec 10, 2026 at 9:01 PM Brian Norris <briannorris@chromium.org> wrote:
> >
> > Hi Ulf,
> >
> > On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> > > On Wed, Nov 25, 2026 at 1:07 AM Brian Norris <briannorris@chromium.org> wrote:
> > > >
> > > > The Central Power Manager (CPM) is a co-processor on the Google Tensor
> > > > SoCs, as used on Pixel phones. Among other features, CPM manages most of
> > > > the power domains on these SoCs. We talk to the CPM over a pair of
> > > > mailboxes, and we hide many of these details beneath a
> > > > cpm_send_message() API.
> > > >
> > > > Tensor SoCs consist of various regions called Subsystem Wrappers
> > > > (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> > > > interfacing with the Local Power and Clock Manager (LPCM) associated
> > > > with each SSWRP. Thus, the power-domain mapping tends to consist of a
> > > > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> > > > complicated enough we simply expose a single "power domain ID" in the
> > > > device tree binding, and figure out the rest of the details by per-SoC
> > > > tables.
> > > >
> > > > Most of the complexity in this driver is in the hardware tables, and the
> > > > mappings between domains.
> > > >
> > > > Because it may be useful both for reviewers familiar with the downstream
> > > > Linux support for these devices, or for future developers looking at
> > > > adapting/improving/adding further features later on, it's worth noting
> > > > some major deviations from the downstream drivers:
> > > >
> > > >  * Use auxiliary_bus. The whole CPM-interface structure was reworked for
> > > >    upstream Linux, so rather than a bunch of DT nodes and platform
> > > >    devices, most/all CPM services are simply instantiated as auxiliary
> > > >    devices from the CPM driver, and share the same CPM DT node.
> > > >
> > > >  * As a corollary to the DT restructuring: we eliminate the use of
> > > >    per-domain DT nodes. Downstream DTs would describe each power domain
> > > >    as its own node (with #power-domain-cells = <0>), and a variety of
> > > >    custom DT properties ("irq-safe", "always-on"). These are all encoded
> > > >    in the driver's per-SoC tables instead, and devices simply use a
> > > >    single cell (power domain ID) to refer to which domain they use.
> > > >
> > > >  * Use devm more heavily
> > > >
> > > >  * Drop 'no-auto-resume' feature. This was a Pixel optimization to avoid
> > > >    excessive power-on latency during system resume. It required unsound
> > > >    overrides to basic genpd functionality. I assume it should be
> > > >    replaced by more aggressive use of direct-complete eventually.
> > > >
> > > >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> > > >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> > > >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
> > > >    downstream.
> > > >
> > > >  * Drop debugfs test helpers
> > > >
> > > >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during system
> > > >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to the
> > > >    SSWRP_AOC domain. This domain is for an "Always On Compute" subsystem
> > > >    on the SoC, but it also can be powered off temporarily for reset or
> > > >    similar. Any drivers for this component should simply manage its
> > > >    wakeup status properly, to ensure it stays "on" in the appropriate
> > > >    system suspend states.
> > > >
> > > > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > > > ---
> > > >
> > > > Changes in v2:
> > > >  * Move pmdomain per-SoC info from .h to .c file
> > > >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> > > >  * Restructure pmdomain SoC tables for simplicity and readability
> > > >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
> > > >    ...)
> >
> >
> > > > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdomain/google/cpm-power-lga.c
> > > > new file mode 100644
> > >
> > > [...]
> > >
> > > > +static const struct cpm_power_domain_desc lga_pm_domains[] = {
> > > > +       [PD_SSWRP_AOC] = {
> > > > +               .name = "sswrp-aoc-pd",
> > > > +               .type = CPM_PD_LPB,
> > > > +               .lpb_id = LPB_ID_AOC,
> > > > +               .flags = GENPD_FLAG_ACTIVE_WAKEUP,
> > > > +               .on_at_init = true,
> > > > +       },
> > > > +       [PD_AOC_CORE] = {
> > > > +               .name = "aoc-core-pd",
> > > > +               .type = CPM_PD_LPCM,
> > > > +               .lpcm_id = LPCM_GENPD_SSWRP_AOC,
> > > > +               .subdomain_id = SUB_AOC_CORE,
> > > > +               .on_at_init = true,
> > > > +               .parent_id = PD_SSWRP_AOC,
> > >
> > > I think it's better to model the PM domain hierarchy properly with
> > > separate PM domains/genpds.
> >
> > To be clear, I think I'm already doing this? See how cpm-power.c
> > registers all domains (pm_genpd_init()) and then for those with
> > .parent_id, locates the proper parent and calls
> > pm_genpd_add_subdomain().
> >
> > > Moreover, we have generic power domain DT
> > > bindings to use to describe parent/childs domains, I think it would be
> > > better to use them rather than hard coding them here.
> >
> > May I ask: why? It feels like this complicates things (see below), and
> > I'm not sure where it really reduces hard coding or makes things more
> > flexible -- we need fairly large tables of fixed per-SoC details in
> > either case, but now we need to split them across DT and driver, and
> > avoid any mismatches.
> >
> > Is the main advantage in utilizing shared registration code (at the
> > expense of a more complex DT binding)?
> 
> By describing them in DT, we can allow fw_devlink to see them and all
> that comes with it.

What are those benefits? Notably, I think you're not actually suggesting
a new 'struct device' in here, and fw_devlink only operates at that
level. So I don't think there are any new devlinks here that didn't
already exist.

> > > Please see the power-domains-child-ids DT property along with the
> > > genpd of helper function of_genpd_add_child_ids().
> >
> > I'm not sure if I understand your full suggestion, so I'd like to map
> > out what I'm interpreting, and see whether the implications make sense.
> >
> > For the DT: it currently looks like:
> >
> >         cpm: power-controller {
> >                 compatible = "google,lga-cpm";
> >                 #power-domain-cells = <1>;
> >                 #clock-cells = <1>;
> >                 ...
> >                 // potentially future additions, where CPM may control
> >                 // an external PMIC or other components:
> >                 pmic {
> >                         ...
> >                         regulators { ... };
> >                         ...
> >                 };
> >         };
> >
> > I think you're essentially requesting:
> >
> >         cpm: system-controller {
> >                 compatible = "google,lga-cpm";
> >                 #clock-cells = <1>;
> >                 ...
> >                 cpm_pd: power-controller {
> >                         // does this need its own 'compatible' ?
> >
> >                         #power-domain-cells = <1>;
> >                         power-domains = <&cpm_pd PD_SSWRP_AOC>, /* ~21 more entries */ ...;
> >                         power-domains-child-ids = <PD_AOC_CORE>, /* ~21 more entries */ ...;
> >                 };
> 
> No, this looks awkward. The node has a cyclic dependency to itself.

Notably, the only current DTS user (commit d6ee7c681427 ("ARM: dts:
ux500: Add power domains"), in linux-next) also has cyclic
dependencies...

> Instead, the "cpm: system-controller" is probably the correct place to
> specify the parent domain with a #power-domain-cells = <1>.
> 
> Then for the child power domains, a child node in DT should be used.
> Along the lines of:
> 
> cpm_pd_child: power-controller {
>       #power-domain-cells = <1>;
>       power-domains = <&cpm PD_SSWRP_AOC>, /* ~21 more entries */ ...;
>       power-domains-child-ids = <PD_AOC_CORE>, /* ~21 more entries */ ...;
> };

Hmm, I'm still not sure how that one will turn out. The hierarchy here
is up to 4 levels deep, so that's a lot of new artificial
power-controller nodes. And it means my genpd driver now has to
dynamically walk its descendants to create a bunch of providers.

And it again makes it even harder for the clock driver to find the
correct power controller node. (Or, perhaps I'm doing it all wrong in
patch 4?)

All in all, it feels like power-domains-child-ids is most relevant for a
cross-provider hierarchy, and not necessarily for an intra-provider
hierarchy.

> >
> >                 // potentially future additions, where CPM may control
> >                 // an external PMIC or other components:
> >                 pmic {
> >                         ...
> >                 };
> >         };
> >
> > Notably, this requires a new node because I do not want 'cpm' to have
> > its own 'power-domains' property -- doing so would create ambiguity for
> > the other functions within this multi-device (i.e., it would appear to
> > be describing domains that should also attach to the clock controller,
> > reset controller, irqchip, ...).
> 
> Not sure what the problem is with that. We have plenty of cases where
> a device node represents a provider of multiple types (clks,
> power-domain, reset, etc).

I was specifically talking about the 'power-domains' property, as placed
on the same node as the clock controller.

In such a case auxiliary_bus_probe() -> dev_pm_domain_attach() would
(try to) attach those domains to all of the above devices, which is
semantically wrong (even though it will fail, as there is likely more
than 1 domain entry).

But I see you were suggesting inventing new DT nodes for these
sub-power-controllers. So that concern is not relevant.

> In many of those case, it also make sense to spin of an auxiliary
> device/driver per provider type from the parent platform driver.
> Except that it makes sense from high level point of view, it also
> allows us to put the clock driver in the clock subsystem and the
> power-domain driver in pmdomain subsystem, for example. You should
> probably do that here as well, if it makes sense of course.

To be clear, this series already uses auxiliary devices for its genpd
provider, clock, irqchip, and reset drivers.

> > Is this structure what you're looking for?
> >
> > If so:
> >
> > This adds a little complication to clock handling. CPM clocks have a
> > dependency on power domains. This is easily expressed today, where
> > clocks come from the same 'cpm' node and can simply look up their known
> > firmware-ID -> PD-ID mapping directly on the same node. Now, they need
> > to find the 'cpm_pd' subnode for this. Doable, but would require
> > teaching multiple drivers to memorize the 'power-controller' subnode
> > name or some similar scheme. Is this what you'd like to see?

I don't think you addressed this point. Specifically, see
cpm_clk_attach_pd() in patch 4. This is much more difficult to do with
your suggested DT structure.

Brian

> > (Or alternatives that seem worse: expose each clock as its own node,
> > solely to attach 'power-domains' properties to them.)
> >
> > For of_genpd_add_child_ids(): because these will be self-referential /
> > intra-provider children, it requires that we expose PDs
> > (of_genpd_add_provider_onecell()) before linking the parents properly
> > (of_genpd_add_child_ids()). That seems dangerous, and a regression from
> > the current driver proposal. (We could possibly special-case
> > 'parent_args.np == np', but this gets messy if you start assuming
> > genpd_xlate_onecell()... If I'm going this route, I'll see if I can fix
> > this.)
> >
> > Let me know your thoughts, and I can try to prep v3.
> 
> See above.
> 
> Kind regards
> Uffe
