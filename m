Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547479;
	b=C9rdL+rF5bntTK3Ih6V5bV/2aWlI5C3cS/qUOF2ZsD1X9VYTBhftzC+pXfOeiEjOqKy+
	 iIFkyudhqaFcGRPJmv2X/9HKg4QhsAlKwVxQC/S+XS9fmDZbEIo+anrX/cPOqcygXVg4A
	 5hFS5IZsu5tukef0Mqv6Z3kobs1u+DCTHXozg/q1B8N5guVl0wDNjEloeZAZCwL/kBRVq
	 jVJ4KCbe7+8b4Lwm8I3zmkqA10BHJVClzS2bGh/t3cr8MhV7WadFkKSC41/ivNIaNH6Kt
	 BJOcD8eZhEHuJugT1jbINTSdVn5a037nQ6Z2PuPpfcJ5KSOJG/UFLOGRzl7Ui5CCcuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
	b=O4yoqAG99K0y3V2qgjcJB1NdRCWxM0e41x/sJ5I2/HrVyCJ7SLDle4urBas2iwA3gi0b
	 qUhGjJk5yeOKBmWSgl6jdt1JJvFBEy5L8s6WiIX28aFMSNTWZgJ1IUbU8AymQBkFU6eqv
	 8LEStSowO5j5Fh72J4RGljC8PTUSngYDKJYeP0Td/5BcW35IXwQMK+M6GoWQJAFKIXQUV
	 HD8Nv7r2F8XqmoFa0SaMpnQw7EUCMvgy20cQKps+L0zgebrYwWm/mg+ttQHjnUDIe4bMo
	 652VGGeruKkUicOzJ2zqgrkNaVobiUBIB9nIzF1iCY3uvH9PSu5fuSTm3o3iQcGx2tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k39Cgg3d;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5377B606A323
	for <google-soc@lists.linux.dev>; Thu, 17 Dec 2026 22:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5377B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k39Cgg3d
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5336a723adso194010866b.2
        for <google-soc@lists.linux.dev>; Thu, 17 Dec 2026 14:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797547478; x=1798152278; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
        b=k39Cgg3d1CHnZk0Aso3UdzPcJpbRWMpXhNBiK7xSQAL/HCBLE0Iqtg4K1sQ4nkUPEw
         NmsF408/FiFJZVyf8vI5/QlwEgAAt8vh3FYudrv8LLWzzIO1Gygwsp6BNF9QpKazbJ9D
         F9b+nq8zTbv9LjCcoOQlcWlpe41UalgRIajYs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547478; x=1798152278;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
        b=Ae7DTphLTRQ4R2TbH/KjjmT+LJ2jqQYiJJd5ztEAa8pna2AkUsVQLCqzLwUi3wsjq6
         h9a1yNmCDhmleagNke8XR7fESDkXJSRclRvURf7Lri58dLTVmhE3d0naMu/tvKlDsVVb
         0jn4kQP3q/8eQvoMtav3nueXjhc7X9vMqnG6gj9nn08pgpfQXjx4PWST5lQCQDvjNWyK
         Gd/K255gxT9hLr8PRrT5Gq9xIhuIQtEfzm1BSLcKcG6Rvs4VQV469/TD965Zn8093JkO
         WukX4QAtiFo5dd0RnZfyTr8Yfx9DdErE0QHjT8mXSlQYFiY9eNIK3Y0RZO7fCWNOksxE
         eQ4w==
X-Forwarded-Encrypted: i=1; AL+hErErdS8FxIaB1MkX2+D/UwXaNu85SGo4q8Wd/xDRW6YabiIL7i22nmNsPwsnbKwqaHCrXotMSNQziYVo@lists.linux.dev
X-Gm-Message-State: AB4q+uFN/nsdQ4xJn3d2oVy+kUWffYIRXnmHspDfMUyRVc+GlOeRyLtu
	JiV+Y6zdLGCqCEa6HkI5Wc/GR0uEKFiuIl/RzQS+QdT8BilGznFBFObzWfbJHmef3vN3Yk0Bllt
	xMnjojG5h
X-Gm-Gg: AZFdTZfh4YqC19u3MdG5soiugccILI7ILkedchKJwKZz6hRj8z/nZxxwi37ycnStJG/
	tlBg5lH3GvUmj8gNZ11oXgOFRD9PGUY3IRPZPQQUuRVDFCXe9vEq2kMxsLZ2v3kB4XMjET2op13
	p2hkApTPxpanDUuJO2jCPPMh2U7Dtyz4NzVHyx51Z+JtFTUk3CxR/RxtjDPM0tmskI1rtYQM/kK
	BF9XaFKAIwkHQoFMGZQMUlXpZ3qjnWR7k532i0OL1j3xr1PcJ4G5IwS+lIj8p7APk6CTHPccodl
	vEYrFr7pCYScTEkXV07JssLsyd2c7uAWEqVe9Xcq/21gQT1obFf3CTWC8KKQ/h8nrSvGoc5LIrN
	WEFEVGVesDrp9+XfkCIRcKY7QGAOXrvXa+p6kcBEeR7OGg0peJ48SrFaUw8n+vRBia4I8pCGLKM
	AaF9HEgwnAgxwnzZDrLJciXNejEMi9TAmLd62CIT5mLINTRGHg8aST4SuSV2F3LoNDr99D060qn
	Zkn1BrhVacfGozLd4VzxmsMyRpJ1yzfr0sDrVSmxY9VjkCNvydaH2BXVX9iLYIMUU2aFxAaRKvw
	WTINHbGB+FlUgTkwiRLD5B3IqEeN3vhvTZSdXIBRIyM6tmw6Zd29fEQ0gVXDaxN7tcTrv5HHnze
	4bBjlVAWcuGOAGA==
X-Received: by 2002:a17:907:d94:b0:c55:4ffb:cd96 with SMTP id a640c23a62f3a-c56a35a1a7amr223337666b.10.1797547477687;
        Thu, 17 Dec 2026 14:44:37 -0800 (PST)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com. [209.85.218.53])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c089cdb5sm4338666b.33.2026.12.17.14.44.37
        for <google-soc@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:44:37 -0800 (PST)
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55abbe80d3so217320866b.3
        for <google-soc@lists.linux.dev>; Thu, 17 Dec 2026 14:44:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYcCwVlpVre5IELXlugV4l0vMelBiVCgGtBGCNBr/VwAJU0xXlEBuZHh7efYdHIiqv7YiLdAhl0AFr@lists.linux.dev
X-Received: by 2002:a05:6000:25c3:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4ec1a8836c8mr5980530f8f.2.1797547080586; Thu, 17 Dec 2026
 14:38:00 -0800 (PST)
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com>
 <20261216094143.440240-2-vamshigajjela@google.com> <179749153113.21796.693056214841981390.b4-reply@b4>
In-Reply-To: <179749153113.21796.693056214841981390.b4-reply@b4>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 14:37:48 -0800
X-Gmail-Original-Message-ID: <CAD=FV=XznyxsoqR94bed+=egnW_30YajRz+zvOnDCc39o5zdOQ@mail.gmail.com>
X-Gm-Features: Aa3M54qvzEtlfeUO8Zq8eWEzN-WHJjOeNJ05YmfwbbJxsxsXSAio_oCwknzp9-4
Message-ID: <CAD=FV=XznyxsoqR94bed+=egnW_30YajRz+zvOnDCc39o5zdOQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vamshi Gajjela <vamshigajjela@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, google-soc@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 16, 2026 at 11:12=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
>
> On 2026-12-16 15:11 +0530, Vamshi Gajjela wrote:
> > Document the device tree bindings for the SmartDV Technologies MIPI SPM=
I
> > master controller integrated in Google Tensor SoCs starting with the G5
> > generation (codename: laguna, canonically written as "lga").
> >
> > Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
> > ---
> > Changes in v3 (dropped Krzysztof's Reviewed-by for re-review):
> > - Make "resets" optional (not required): Tensor G5 has two instances of
> >   this controller IP: one exposes a reset line to the AP, while the
> >   other has its reset managed internally by firmware. In v2 I had focus=
ed
> >   on the AP-reset-exposed instance when marking "resets" required.
> > - Add optional "interrupts" and "power-domains" properties.
>
> Please send complete bindings, not partial ones which receive review
> being later dropped.

FWIW, I think that's what he's already done here in v3. When I
reviewed v2 I noticed that the bindings _weren't_ completely
describing the hardware, which is why I requested that Vamshi add the
extra bits to v3. In response to v2 [1], I already mentioned to Vamshi
that "the DT should describe the hardware."

I assume your comment is to ensure Vamshi keeps this in mind for
future bindings, not that you noticed anything specific wrong with
this binding.

As far as I can tell, v3 looks good. Thus, I'm OK with:

Reviewed-by: Douglas Anderson <dianders@chromium.org>


[1] https://lore.kernel.org/r/CAD=3DFV=3DVLjPe1U_6LOtxZO=3DZkc0sRHH+28PgYVq=
yCGckEJ=3DnAtQ@mail.gmail.com/
