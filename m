Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664625;
	b=qeoaehF+uLFVcPsKS4HQ4g9HVr6yywhC3DbWF/uAUz7ZRMs6K+MQoIszVIhSp/sdJmhg
	 y70r1EViT358soD6/6tf3ms2lwV5Bw/0PGiRhA4GUswMdluRpb/9OKBgcjE+Ux+LC9Up9
	 9IhdBylzbt9KUcvOjYlbGQ8f2z/+FcA3dH/GmiKJwLgpUl2Fsf0PFojBw1muYlwmbMfS9
	 wV+Tv7+4kpsdpXvyn4Q8JID0neXG8Xds2X+medUen8dPcSe7AMc+tQdRIhMC6mCo+6aTT
	 dIn3igA8WcqfhkSqLZ2ET3iPfL61i1h8lBGb9J2Bohl9tVNjC7YdSmAwiw1R+XRgLnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VP2d0w+tQnMeXkYO3i4fBqwIuj6/hh5o0A9ODFK4vnU=;
	b=EHKCS039+AWWWuIXg8Mc2pAbQtnXWCRTYyGAhUY+SHMgkJNPfSCl31eoi34EtyOHfDsi
	 aDa41ip4zvyrZyZalNFQ0sj3wj4kPzFj4/dLy7EbvupfytxgE+kSmjjUZMkXEnJ9HbHi4
	 BTFpRX97PQct8YiPOD/csra74KZbhD0YGy5OoRyBzpDQBHG0vyphQvQFH7hYbawSu2n2u
	 S2heyk7ZJHO4+7jUL3LC29mKOl5oxXluJjZ6uENxQnbYHF907JhmughCc8IStaU1NoLt9
	 XN80n3Aes2LXJagIC5hjMTkPfdcuhttHLj8IiTlyiSELkbuXHNMFZdjpELCYSismQnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q07hHZtr;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF9B606A331
	for <google-soc@lists.linux.dev>; Sat, 19 Dec 2026 07:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EF9B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q07hHZtr
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so746009f8f.2
        for <google-soc@lists.linux.dev>; Fri, 18 Dec 2026 23:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797664623; x=1798269423; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VP2d0w+tQnMeXkYO3i4fBqwIuj6/hh5o0A9ODFK4vnU=;
        b=q07hHZtru/xTSHQ3WTEi+XNEOZkhqq/mnrZeq3Z6Ji7ST4VGTR3y+UI8a89iJ16zpt
         tCcziPKL8hE4AjGlZRXOSJPmN9P45UNKL8Z4wRpW/Y2wsvp5iAF+rVMzR8xFjC0zDkyx
         oGgzul1/W/tzsDsgHTfa888y2pwiyzVG66UIaTzj2IvBoRmkpQ44MGwhnPH2RfOZWKLy
         lfSPnCb0A+RuOY6qVnmj2t17MCku1jGB/TRqJ9SMsCeCbpkGatWMLf3Hoa3Wk9lo0v5Y
         0XvgJWs6YHmdsEdVv0imPRymu0GIFyhAooyPc+uG24GRWkpVjD0+M+TfO9vnhCvuCIEI
         PcSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664624; x=1798269424;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VP2d0w+tQnMeXkYO3i4fBqwIuj6/hh5o0A9ODFK4vnU=;
        b=b7sJlLik97MzJMhlzWN3l8U/WXNjxHy3WAnqazvOF/u4yFYbLPXDkyAugXRtgDlNnE
         8BCE9gLYGIO/14QT4BMSujVXaNbxYnxJP+dMemdbLLsSr5y7v0CZ78pVzE3lQnlq4k4d
         7KvF7yIdN468heLTPC6zLiDg2Ux9MXwUrSDEfVTUMbQ8lSkcLmOr2iTtd2fbTui4oBfe
         P20W4vI/TTvQDaVvbMoJElvU9x2hYk5d7GtrFP2/hlRMXyvSDZnic75/i4S7rIQTMYu9
         SNONWqpc5qyOafN1ztsYZ9Ksu4FMCCUfgNDDEdwpl6PARSrhgoZmXctuZqSMuI5TMDez
         H6LA==
X-Forwarded-Encrypted: i=1; AL+hErHI/+qNlmm+IvJB05+PyXsNuV9GjQW1trUY7kDmSLGGModKL7gEGr65f5BdHXRk62Ac89qat+YNRiEJ@lists.linux.dev
X-Gm-Message-State: AB4q+uHdk9jiua861oGN7wY9C2yoE4MP0ZqJ0oqhuiHWWDXYtUuaWMBH
	IvnpXLLGvJuJZbLUlFXMu13hHjqGax7St44rJldGmxEmTkfZW4uURDuiQOhLnXhKCLA=
X-Gm-Gg: AZFdTZdjVZ0XUG7285GfIsdw8IUvqD4UB57QgLmGic77b8ufZSKofDcjFghXE8kmM63
	W9thltMc3xACIJq0zLQKp5t71TKNBO0qlluacFxRdKweV78yWDGWYPeQN06lgUH6yXgr9y2702p
	yqrPI4w3IpGfd8emOLa+M04EZ6+fe87i4N5AFXKOebP9PaspOx25iZdmXryf8lR0j4H2CCH7aDB
	LXtGVgTqMIiXRPdZwpY8/naPOD/WkWme8diN8YZtAkHIWuAh0OknvsHdWJQBl4mQWehN/rkYruc
	J6YJU198iE9bgFOkm/1JmZQaP/WZQpZHod/N36li/lPRzArNvR9NDy8Lo0BNBB2m555Gj+wVqia
	Yp4Xwxq6VSvQPBlv5B1hRHdugQ6c3SddcO331GT/L7bauySwHPk7Q8CCR3hB6ozU7X7Rao+1iOl
	RonbZ6R19QnTu0uopubp7TkrclGEUFd07H3BxJVGKXc+bDjR74RMmSt+iQzt+OzoBKmjgc9v2hJ
	ZFpDe/oHMY3m3u54Fg1SM/J8sqdDW138I21pOqKbrqepbKOJKpW4X5q8Cp3+McI7wPhBQI6iFvC
	Xhy5bMwqiHsQnrJawFJb4ZQ3dfJstAADtGRdAcF3S/IBfkaWU/qy2bBDUiq0
X-Received: by 2002:a05:6000:3106:b0:4a6:d298:832c with SMTP id ffacd0b85a97d-4eef6cd2beemr1020972f8f.31.1797664623159;
        Fri, 18 Dec 2026 23:17:03 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm1476730f8f.23.2026.12.18.23.17.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 23:17:02 -0800 (PST)
Message-ID: <b05d854c-7238-44e8-9352-5fab3ce94599@linaro.org>
Date: Sat, 19 Dec 2026 09:17:01 +0200
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MAINTAINERS: add google-soc mailing list
To: Brian Norris <briannorris@chromium.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>,
 kernel-team@android.com, google-soc@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
 <ayVn_tMn2vUQ8Z0C@google.com>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <ayVn_tMn2vUQ8Z0C@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/18/26 7:06 PM, Brian Norris wrote:
> On Fri, Dec 18, 2026 at 03:46:45PM +0000, André Draszik wrote:
>> A dedicated mailing list for Google Tensor SoC development is now
>> available at google-soc@lists.linux.dev, archived at
>> https://lore.kernel.org/google-soc.
>>
>> Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
>> alongside the existing lists.
>>
>> Signed-off-by: André Draszik <andre.draszik@linaro.org>
>> ---
>>  MAINTAINERS | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 08f70fe7acaa..409e4e1b0fe7 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
>>  M:	Peter Griffin <peter.griffin@linaro.org>
>>  R:	André Draszik <andre.draszik@linaro.org>
>>  R:	Tudor Ambarus <tudor.ambarus@linaro.org>
>> +L:	google-soc@lists.linux.dev
>>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>>  L:	linux-samsung-soc@vger.kernel.org
> 
> Since we'll have two soc lists (Samsung and Google), does that mean it
> doesn't really matter if Google SoC stuff all goes to both, even though
> there's a pretty distinct line between "Tensor built on Samsung designs"
> and "Tensor built on Google designs" SoCs (and therefore drivers, DTs,
> etc)?
> 
> As a developer of "Google SoC" stuff, I don't care -- I probably want to
> see both. But I wonder if a developer/maintainer of "Samsung SoC" stuff
> would think differently about the non-Samsung-Tensor work.
> 
> Or maybe I'm thinking too hard. Information overload is the default, and
> everyone always has to apply their own filtering (manual or automated)
> regardless.
> 
> If we did care though, I suppose we'd want to split the MAINTAINERS
> entries.
+1 for the split, otherwise one ml entry is enough. The idea for a
dedicated google-soc list was to not pollute the linux-samsung-soc
list. Keeping both under the same MAINTAINERS entry defies that.

Also, google-soc is not a subpart of linux-samsung-soc, like
linux-samsung-soc is for linux-arm-kernel.

