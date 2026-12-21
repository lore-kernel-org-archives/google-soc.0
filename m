Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797852824;
	b=aPR3FzN3w2CKR06f+kyOPzT9N6rDTd6xBRKuGsG3ypmymawl8muk5g24R4vWGe4bAPSj
	 2hMuRFVWFCmHVOqMrSs7E3qPSmLmEVJmDb1CcIJIE6B9nTRaMvfXuAYL3Fhqnom23vtrj
	 z2VMnSoKPOkS5/fvZL28SsuqneX4EPzVcPxOcJftAurCBFA7vSxxC0ZuCzoYegdaGpj9U
	 AL3I5ogZCJ2Yk/QH5Wo0RLCBg2M3J3itI6m0nLEil7jx/8b0LcOGT/1Rhtq4C1PWGPph9
	 Io68Vw2jH8EPgTEJdyZd29tq5ZCqXvsNIwfaQno/3EIHV3VNzIYphcK/GZDziRb3W4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
	b=zRHie7sfzVW05UueI2ca5M1pIoGqTUpYkNZovB9SGh4TpZkTwd1DN6XE+mxILzHt7tFf
	 G8tBFkqCGLX9trb9yTsQntTaCjC35vlXdkEVnfvLEQaKtYToQe15nCbabEotWMNF8XiNs
	 j2nytAWSHxUvCwxAqbbD/mrEKG6tV9N5zko2RaS6yR2iC10rnc7VZt8ynj9PABy3L9VnL
	 3hFuC0C+kp8WwrMDm3I9RvxEnS8XtMLtir2OA3a4sRdaxLx3iU5jth7EFdG4Ov2CLZrv/
	 Vs5OoLy/JY9WJeZKz35b48Tbt7yXRxTYpRuLYQ95zEvlemR0GI1yrdUAKvLh4yIk1AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pFaIG1q2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C563606A333
	for <google-soc@lists.linux.dev>; Mon, 21 Dec 2026 11:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C563606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pFaIG1q2
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso5570939a12.1
        for <google-soc@lists.linux.dev>; Mon, 21 Dec 2026 03:33:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797852822; cv=none;
        d=google.com; s=arc-20260327;
        b=iVhwT7p1RihDIp8MS23M4uT7xiQtUV7FJO5xtpnxUSRZTCFzxptywsWFJQC4seb9Nz
         JT6wYnHRGLYIc0BNBiJ/O4rAkO2/5FlrHNH8z1U3XU1caxjhhyVuFZ3dM/BX0huKjLe6
         zH9sjZ+vWIAUpfUPceAuY/TZmOXb6tSq7nRg/jP19vTkVppqEAOPV0MRU7JvMSpPjfly
         +gveFOZ1IG6OOj3+GhVNEcUZw9WXpyNOPvMpq/zb5B5rm8LztMJWvmkrm6qmOOOSGOeH
         ky5jGfjHYVPD7kmB4njdduFIiiZlv+VKtiJ1/Ro1D/UBCs8nV7QTh91+nL0H7pzsiK82
         0+UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
        fh=8wQqyZ5pRvt5EKWqDgoU0pEBNhiSQncZHTrKPiJMU/o=;
        b=PkSqom75MmMOB1rTh4Txgnq/9LYMDCseO/YZgv7HCzPkwbbZzy37/cgS/GiB1aE0D6
         mgd8E9/KH2fG7S/u0rWig2M/xfaumX9OlC61+WR07ajeK3gQl/1gSvfwPt1sJoJV59Wx
         gX2m8Y1b0nu8kbInJMoaefjiY/zGINwhKyphNJURO1UMV9xDbpdaQC6mCv4zoT/heSS1
         5z/QCHqnsoTIx6F9CVWo728yT++7ZCQUv03p9kA7wPeMj5x806/BU+o1TzlSvGtzRQe/
         dxOV2bRwnEbNiCoZQzuk8dB6oaMvu9Z7ygRZ5dnLQ3p0u0wPOYklw250TJeplMueOztw
         /5gw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797852822; x=1798457622; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
        b=pFaIG1q2011Z0a4x2d1CfUlWQHkwnJrr11oFS+vMPvTfu+nou2xGdNIrDKDlpbRIwz
         26kjjhINlBIjSC3g/8tjislxkTBLxC7nwZpqv/6rKxE0Dt8zfmdnVaKDY7Hv/9ouR0PP
         PV8PH7vn/zEAlQ1ZYtl2NTX1vfG/20vKsh4+2jkks2x4QnCr/BpzzmYkGOhPvff8SfnH
         XgdwPwoS8gQx8lUNTnze6J4XBKWjT85SiV/1+Os2G3nHcxkd1lUD0qaP2B2606oGE+2v
         F8yERVc6Af3NdjkWLw3mDcysCy3xTyvjhvtSiU81/D9WCLZQpzCmUwEkbZacPapFaUbf
         f9jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852822; x=1798457622;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qlRRfwd7cZOBiZO71B3/+xEjNF73HGUaeQRMmC60QsM=;
        b=pUwAALNtTLxERlRvH21OhkxmOrKCtn62lIo9yJ8AdFCGVmXwUjmw96dNpta9Kyxc6e
         OkTLNu6vabL8tqTzdA5XiyoRLGA2Q0cMUImMwIEsW0ZUsf617FxntDXXqUhUcy2UC1+f
         aJb6eekfEkZEno2FtICIBMZ7i+xIt+x6Sf65dN6u8laqMnUF+TTLpIcQN16592F/oVAj
         SFJYLy1FlLG48rtZVSefDI3ARDMBLtQsG28joj3oqOHGgeldROtSPx6LnwJD3xcCIYQq
         +/dUPLajMwT7pysumXSNavPZ/ffXHvstkxmILiv9RaNmZwJGfGNkM2o5F05ZQyYDmsPP
         lo5Q==
X-Forwarded-Encrypted: i=1; AL+hErFTTPnTO/dDmfh50F6Z7syvjGg22yPebI1vJR9HTuk+p9XutOsfti38kLQktV0fvY7h6o2P3eycEETG@lists.linux.dev
X-Gm-Message-State: AB4q+uGFPObWuQoHaq6/XUj7NucGaTDSkYDwBm/9h+MrdaEBNFFpV8EN
	oOge+m4yWNPHvN5taVfeN66ErXzM4Ek2VNBgIfTGcxv/JnlKAMiBz5lS5Xr7TgRs9ZOggPIDvuJ
	E2URGQobc6i/Rc5Qkh6rNTVUiZG4R5R9x/2f9VrfMMw==
X-Gm-Gg: AZFdTZfaSYTf7y8ZCYrhdv6IgLS4uP5wdEhbeg6RwIg3PohNejoK0jmRE9//vy/C8Cn
	AWlRm4fUG5Qbt3aaxAM8sMn6bJOCbXAaL2iVXvsgLOZsleegE/QHIdVv6/9MCELSsh/DN/GY0Bg
	K6+hPfFWWHnO8OlX5eDdhKN+0MenyZBX0SqVPW5Wyp7nENmVj0h7H+4hqxY7kMDypS4vJr7IQxJ
	KZX2QpDVWzFGvB+BIeC8Iw6qhwChhtX/vLYsrr3hT6AQ+IXpCYZRIMUC+95a+ODhQNwVGQpj9/E
	xZ5Ya4quHmDYssSY/4QNNovk2KBkNbJHm0QOTppRD4Tgv2zhbtIJvr4SJRPGpzdb5sbEgSBEusN
	Ea3pxJA9ZtqYQxBeygcFV41n46iABrwFixu1uU8Manz0Dc4YhaI7qVpVPvqcXeMa5+ZiLvOtVCA
	3XBcC4bw/8S4XmiaXv
X-Received: by 2002:a05:6402:a0da:10b0:6c8:7d56:a0d8 with SMTP id
 4fb4d7f45d1cf-6ce646a3f51mr2812064a12.41.1797852822370; Mon, 21 Dec 2026
 03:33:42 -0800 (PST)
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
 <ayVn_tMn2vUQ8Z0C@google.com> <b05d854c-7238-44e8-9352-5fab3ce94599@linaro.org>
 <b0179aed-5a92-4145-8baa-b16106223218@kernel.org>
In-Reply-To: <b0179aed-5a92-4145-8baa-b16106223218@kernel.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Mon, 21 Dec 2026 11:33:30 +0000
X-Gm-Features: Aa3M54pjE6YndqfdTnbtvUTKAlSIgtp0xpHkbcnR84MZZ4BcFgTqPK7pfWfImcQ
Message-ID: <CADrjBPo=6GUUQM0VM1qOmWbjfwcMHq1+c=-g42QkFCsYC17=ZA@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Brian Norris <briannorris@chromium.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	google-soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi folks,

On Sat, 19 Dec 2026 at 14:14, Krzysztof Kozlowski <krzk@kernel.org> wrote:
>
> On 19/12/2026 08:17, Tudor Ambarus wrote:
> >
> >
> > On 12/18/26 7:06 PM, Brian Norris wrote:
> >> On Fri, Dec 18, 2026 at 03:46:45PM +0000, Andr=C3=A9 Draszik wrote:
> >>> A dedicated mailing list for Google Tensor SoC development is now
> >>> available at google-soc@lists.linux.dev, archived at
> >>> https://lore.kernel.org/google-soc.
> >>>
> >>> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
> >>> alongside the existing lists.
> >>>
> >>> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> >>> ---
> >>>  MAINTAINERS | 1 +
> >>>  1 file changed, 1 insertion(+)
> >>>
> >>> diff --git a/MAINTAINERS b/MAINTAINERS
> >>> index 08f70fe7acaa..409e4e1b0fe7 100644
> >>> --- a/MAINTAINERS
> >>> +++ b/MAINTAINERS
> >>> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
> >>>  M: Peter Griffin <peter.griffin@linaro.org>
> >>>  R: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> >>>  R: Tudor Ambarus <tudor.ambarus@linaro.org>
> >>> +L: google-soc@lists.linux.dev
> >>>  L: linux-arm-kernel@lists.infradead.org (moderated for non-subscribe=
rs)
> >>>  L: linux-samsung-soc@vger.kernel.org
> >>
> >> Since we'll have two soc lists (Samsung and Google), does that mean it
> >> doesn't really matter if Google SoC stuff all goes to both, even thoug=
h
> >> there's a pretty distinct line between "Tensor built on Samsung design=
s"
> >> and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
> >> etc)?
> >>
> >> As a developer of "Google SoC" stuff, I don't care -- I probably want =
to
> >> see both. But I wonder if a developer/maintainer of "Samsung SoC" stuf=
f
> >> would think differently about the non-Samsung-Tensor work.
> >>
> >> Or maybe I'm thinking too hard. Information overload is the default, a=
nd
> >> everyone always has to apply their own filtering (manual or automated)
> >> regardless.
> >>
> >> If we did care though, I suppose we'd want to split the MAINTAINERS
> >> entries.
> > +1 for the split, otherwise one ml entry is enough. The idea for a
> > dedicated google-soc list was to not pollute the linux-samsung-soc
> > list. Keeping both under the same MAINTAINERS entry defies that.
>
> I think the problem is merging GS101 and LGA SoCs together in one entry
> as well. Or rather having two mailing lists is the result of that merging=
.
>
> Years ago I was using Patchwork to manage Samsung SoC queue, I stopped
> it probably somewhere around 2020 but now I am back to it, epsecially
> after b4 review interface. Since GS101 patches are sharing Samsung code,
> thus are supposed to be taken via Samsung SoC, then I need them to be in
> the patchwork.
>
> If you remove samsung-soc mailing list from GS101 entry, I won't get its
> patches into the queue, except being CC-ed.

I'll send a patch in a moment to split out the entries. I meant to do
this after creating the dedicated google-soc mailing list anyways.

Thanks,

Peter
