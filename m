Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362304;
	b=azcHiJ4A9v04bQQYSi7xdp8mS+w8Y2Rkuz6kknZt4V+2cXPOBhOCWE/CRhLTQJycV+GG
	 JcvwJMmEPdXUu6mPQzSGkxSpoDkw0a6Zbsa+lZgUXbOZJSG/DDYg0UVO8AyBp2HC2Fh2o
	 IO7XkbSUjY8N2hue1nWMTcERigKMRX4X5XlqnSo/fkosS6vlqBUFnsWnkRr6tfVDTVtPl
	 nn1ZZ6Oi7oLf5wIaKX49PC+GfONcGf6nPq02DIXCoP5/xI0cahQxqFSOomTqCsFjUpeNW
	 g8VFZOh3beTvW7Na88rtINBEH7tHOlkT0gh5I1IzbesiDDt6zEWBoug/+YzFaIZ1ZUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
	b=dxt5M+tYvgDyiJOKhWxodAZqwVynu+9/KoamPD/0CHo4zkR5146Q3nQJgkbEIFNGJtp0
	 m1dOO51ojolSUjD/20FrUQtK5iHrHjzyrjPpKBtM+FjhZDXZtGK0lmfdfUNDOJ0Vc+gvE
	 e8+HE353wy3IYO63PpNPkDdJtAJlbhrw9Yl6WmazlYoTRETuJmN4B6h43CNxHRkUkvDtS
	 mvW3KrP9mG+G2yrLk8TLxn45nly/6Hc8ts/9CoFD3XH5QW0hhJN7V+ASwXHC2BiUkQD/+
	 EQYLKnmQjCF0hoOUvN5UYrdWd7kxsPGPljmo6QgAhvWQBsjYTpnnyEqRPgeto20WyNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="UQ1BUw/a";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A2F606A31F
	for <google-soc@lists.linux.dev>; Tue, 15 Dec 2026 19:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UQ1BUw/a
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55df91cf1e0so26841cf.0
        for <google-soc@lists.linux.dev>; Tue, 15 Dec 2026 11:18:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797362303; cv=none;
        d=google.com; s=arc-20260327;
        b=smPTzSRPnzaCwDpUlvtTrj3vhkbwLBC5Df7C2jmTqlIVSFPscYS9enPBiZQDX38fll
         ESxFbUghnyMsxz6LmXKMQDFkmk9NmIlrzdyIP9scUhCw08fAasIif+VeQMdY8JX69w2u
         ZcKn7f2GdA2CI0di33IJRKH/PwZlnY8M44jyID8TcL+4AB/RSA3TLQje6lLZWGDIHieS
         sLvwnpQ/QRQOmfzXVHiQTiBkPgf1QZ0Lf1UvpQgUtXuM7vgVBJ21Pv7FzRKPWkypOPX5
         rdXBAn4lrnLZNR7QPHiSrgDlJM0pMYcTkqZNAdcn3ZJM00nzz/ejGjfyK+zixYflvBAd
         yKKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
        fh=ssYVVRqmvSgJAy2Eb51Sj4c1P3UekVLaL0v0e4VBIvk=;
        b=gZPJQ/gaiMQD1jXkWZuJVe0/T4v9ktmVBIyPMU94UFLji3Yy5aIJl83tW2Liae2Je2
         Psa6SPawVaiCsEnYavWpXNTHeeo4NpFt+DGlWsgk02nV/H5P2Ab32vlDEX0oFHiId31E
         VoyiWX/xaJIFpm+ozTuitTaFzRrutdRmGyO9iEcJ+0ewsIh63R/3Hwkjxs3Qjfzsq5CD
         dEr0XZhklxZVLBDTPRW5NSbxsSbcAPfuwsmfpURTADykzaW0Cnp4yXPE7JGhbjHMUvYM
         aMNmH1tLwoHiGwbgDQSOtI+aiqIQJXQzYk0S5lSh+HuFDZANE+sAL89PBeC2a6HN1pCF
         1B0A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797362303; x=1797967103; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
        b=UQ1BUw/aSngf9PtwJSu+lVD6kwPM06vL7cDQ0+HnNr0Iqex7LZv3zabRdZ+wKmsd8t
         +6PXJNP3G9uR0BobIIU+XdJ3GM2Nck7dfECNFpWv6aiDBvyyhx8/yq30NkyijAwcY/rH
         3QhXqHiMpE749NK6quTQ8huqB9OWu6yxU38QXWXv1WNlBGkXFG3+XRlTUpkH8Pxgh5Ge
         i09Wa7R0x+wJb4niCl9Zr6zdLvjtdGOGmvqksr2tc2JjmBi2ntFN+PgTk/n9HHNhHP3J
         wf253J0eT8WOgQKUhoiy7e00Ku4TUzKeKHbxPp+z4ClVlpK1gWosQOfCdOuU+N7sRDfI
         iz1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362303; x=1797967103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
        b=li4rLJkIdS1Amt/sWX4/UmCUGHqRId0YUzonDWKv9gQBKvO+JeXJFP86Z8J5gqFJ7w
         7Dup1lncTbznWbnjMW0DUSugIynmhTtnRZTO5AlQ7lItyg5oRROgYtLLeMDBBnzqm+sd
         F8ANXvFiab6/I8BtwmZHYKv3ucOe16VN3HeqT43jWfqoLmgA8tqQqBdztEOrk8MhxhUn
         JtDURQXMuV5OAkoEBvurejqSZDfVR0FYJkAhKTMXeybjck4iwgCvNZV3yfyC3eXyx4RZ
         /ZhCrhVBbuUXlzLsz7/MybrtEUTqZVkLBZvCtJZarr3q7ZVsIi1HrpZSgiv+sIIsFXks
         GskQ==
X-Forwarded-Encrypted: i=1; AL+hErEa4sLBNO5NJr00bYAo+OoF3XEAZMLs7K0s2+mx+8CrF2vB9pmjgUxSjyYBjMV7w0wsqDGVkJEjAK+m@lists.linux.dev
X-Gm-Message-State: AB4q+uGc2c7PlsjWzBBLM5OA5u96ijmkt4KuV+TSYFMMsyV5E7Ao7L3F
	U32RRIrpOehxECspFre/XIa+6iFqOc+kZ5yxwsgNBOS3Y2QBt1s6iadSiL3VPZZlV4NYsVLxTdM
	vys9/c9JPoeezhsLYlt3qTkSXvBZaSy7zmg5e5YYG
X-Gm-Gg: AZFdTZeP/gQNV1giP3A8pQHGy8QGJxcQKvSPAhl4ajKoHmBMG1pa4eyOryY4jgmZQzW
	yzoMUSAtm0P9YjNSAdSxpdIw6y9HB7XkJPOd/nJIJ0eS5O6EG9ajV/zgyw6v2zFNQdMAbllHj02
	ViRhziNImbsU9K/TxOFKOEwzljLJFV+K9Vs+BZHdTWjaG4XAN9wRW2ZEEDe/LwgsFucSd4O8ZRy
	WBAI0WH4JosvXwFDv40bOO12p5/89Khf1umBVwYKIVSKcOmO0cBb9eHeWSFhVkgXHovqcEoHH2P
	4VdIhc1VyJkawZm8nHhLZEx13k3O6otmTf9uALBU8gPGJC902rNJB3cQtLIYdKGvHs4XtoCUhUy
	vGrlG6WAn5c6KgCVfK/GfzjT/esAH7Os8f6BwQemK3YEpHRwC5SCwai1abO0T3Wf1Icz+l7Pn4o
	fnDq5KM/poHIUypZlhO/evxSyp5eq120PqnP3ikPatE6gaQZSntd89
X-Received: by 2002:a05:622a:17c6:b0:536:6ae9:f55f with SMTP id
 d75a77b69052e-5603d7989a8mr2408261cf.7.1797362302103; Tue, 15 Dec 2026
 11:18:22 -0800 (PST)
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261115180147.1208082-1-vamshigajjela@google.com>
 <20261115180147.1208082-2-vamshigajjela@google.com> <CAD=FV=VLjPe1U_6LOtxZO=Zkc0sRHH+28PgYVqyCGckEJ=nAtQ@mail.gmail.com>
In-Reply-To: <CAD=FV=VLjPe1U_6LOtxZO=Zkc0sRHH+28PgYVqyCGckEJ=nAtQ@mail.gmail.com>
From: VAMSHI GAJJELA <vamshigajjela@google.com>
Date: Wed, 16 Dec 2026 00:48:08 +0530
X-Gm-Features: Aa3M54rA36sN5sexiU0jGOCQ9PWb0J3PEyFcQUA28gTh04zojBmhJ6IL8QvPNnE
Message-ID: <CAMTSyjpR3y-GMVctTVW_UcaKzYWgxx6H3oTexKGHndQgFUdVFg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
To: Doug Anderson <dianders@chromium.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 2:02=E2=80=AFAM Doug Anderson <dianders@chromium.or=
g> wrote:
>
> Hi,
>
> On Sun, Nov 15, 2026 at 10:02=E2=80=AFAM vamshi gajjela
> <vamshigajjela@google.com> wrote:
> >
> > +allOf:
> > +  - $ref: spmi.yaml#
> > +
> > +properties:
> > +  compatible:
> > +    const: google,lga-spmi
> > +
> > +  reg:
> > +    maxItems: 1
> > +
> > +  clocks:
> > +    maxItems: 1
> > +
> > +  resets:
> > +    maxItems: 1
> > +
> > +required:
> > +  - compatible
> > +  - reg
> > +  - clocks
> > +  - resets
> > +
> > +unevaluatedProperties: false
>
> Looking at downstream usage, we may also want to add:
>
> power-domains:
>   maxItems: 1
>
> Since at least some instances of this IP are power-gated by a domain.
>
> We probably also want to add:
>
> interrupts:
>   maxItems: 1:
>
> Even though the driver can work with polling (and I guess that's what
> you do now), the interrupt should be wired up and the DT should
> describe the hardware.
>
> Neither of the two should be listed in "required".

Agreed, will add optional power-domains (maxItems: 1) and interrupts
(maxItems: 1) in v3 without adding them to required.

>
> > +examples:
> > +  - |
> > +    #include <dt-bindings/spmi/spmi.h>
> > +
> > +    spmi@14853000 {
> > +        compatible =3D "google,lga-spmi";
> > +        reg =3D <0x14853000 0x100>;
>
> Should the example address match an actual instance of the SPMI on
> lga? From what I see, it could be:
>
> reg =3D <0x3a1b0000 0x200>
>
> ...you'd want to update the unit address on the node name too, then.
>

Agreed, will update the example node to spmi@3a1b0000 with
reg =3D <0x3a1b0000 0x200> in v3.

> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -25243,6 +25243,12 @@ T:     git https://github.com/cschaufler/smack=
-next.git
> >  F:     Documentation/admin-guide/LSM/Smack.rst
> >  F:     security/smack/
> >
> > +SMARTDV SPMI CONTROLLER DRIVER
> > +M:     Vamshi Gajjela <vamshigajjela@google.com>
> > +L:     linux-kernel@vger.kernel.org
> > +S:     Maintained
> > +F:     Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
>
> Instead of a separate maintainer entry, maybe just add this under
> "GOOGLE TENSOR SoC SUPPORT" ?

Because SmartDV is third-party controller IP that other SoCs may also
integrate, I'd like to keep the "SMARTDV SPMI CONTROLLER DRIVER" entry
for drivers/spmi/spmi-smartdv.c and its binding, and also list
Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml under
"GOOGLE TENSOR SoC SUPPORT" so Google Tensor maintainers are copied on
LGA binding updates.

Thanks,
Vamshi
