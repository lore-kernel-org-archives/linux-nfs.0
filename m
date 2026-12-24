Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134216;
	b=4n58PL+qWHphFbKtloBP9xGHFKvqKveAsK8Yx1L5MebAOTymDj3y2BQhz4QhU83osFPW
	 HJ1p3XPMN7IpsJ41+/BEpEHtxZ8hjCcEm9FywSm/kKAbRptUvyDhHuDilbe4JizCoB3PX
	 pCmELmfadXCTXAcG7YJyuTIhThNazmM+eLGs3r3gqAbAgPoFSLFqPCtE2C4701gEu3KZI
	 hCk3TNKkC+bcdglcn+OjUN9UX/AWDiBh+54ub5GAqMes8nuZ4+C/sb4JD8bIJL4pswkXI
	 VR4rrVSkWR5apxcbI7zF8ccvJj6lp5EyWIg/iqmhTlhpqCdx+AU+8X6egKC3TUwbT3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hLXpwAgN2ZPr7bAE9LAuaeH2nCvjgIP22NQ0v9XETuQ=;
	b=NtSlMDx9TamcGte8kR6eaqqt0Cf/JeLar4N+H5MoRctHUSoLfzUW00oqiD0TvDILI3aY
	 oulnOPMo0NB/6MkDFV5bxjKqF0Z0V4rau57imeY856C1aSPdtSPNI3xVNouTVnN1lxUGo
	 XCSy4NS4V13wdeIWJtLd26W+iLD5diVmntXrk/CyArlextIx1rJhcnna42GpxIy6nFDyB
	 h5sFAJhxhmx188BcoltsmeeGq2U/jhHLZ7O8arZd8Ws3a+Xs6CZ0Itjy2i0J20yZ5z3p0
	 kuDzWwJxlxzZJI/DVxOmm85IDZ9F4SmKLa6jAvQ3A4QJcTI7TbPdv2TV9GfITmGJSDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=DlBPyvJA;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7866A606A320
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 17:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7866A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=DlBPyvJA
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c530a7692bcso358914766b.2
        for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 09:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798134214; x=1798739014; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hLXpwAgN2ZPr7bAE9LAuaeH2nCvjgIP22NQ0v9XETuQ=;
        b=DlBPyvJAyuMoADNRoK7UiDjNlKj0nORSL6a3M8WVdG9xLoQ0CnHbL5eMNx/ljHu2/7
         nfNvkbpveskFgYCp/eK0ubpMo9j+GhcEBEPvIy2SNo73p2OrdPlqsLiLuAUirLoyo4k0
         6/pH15moj928b8NjJORJzv76RV1RgYw20qa2Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798134214; x=1798739014;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hLXpwAgN2ZPr7bAE9LAuaeH2nCvjgIP22NQ0v9XETuQ=;
        b=oov6tf2G3QjYLnYDNPz9k/qH/7tI04D/GYfI0X38E7GtrbrQigx3TfLQCaI24g+JFs
         xbPyf4odR+OluFdOphlYXnQQd69L1fALcNl9IBj1Jp2vL3awTQufEcmEkg6cguHwt69P
         sPfWW3DDXjMQW3k9yYq4P3AXjS7teBHgA0y10OVAIXMo0ne4T2K8eLaE/ET4GBzwBmaj
         6JfI5BiTVA1DPDVFhCyzjpsanFDoHXYNV4ATs0Mt5fG6HnU13owHgPvXseRqvkk8EJPD
         0Ys3+31DKz964wlIRfEi93IxVlKPq1zakUzetLStzFbHIgkUiSMeUaeyp/hraU5bYO0W
         e/3A==
X-Forwarded-Encrypted: i=1; AL+hErG/Bruhb2XZ7Ixkw46ZEbXDrv3zqwlAPMR3fU3qDyLNmAzAos6k9Jh70fV+kNZHCdD593fAX9bMbEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE913MiBHaELtkGkLraVxpAsRnRSqyY2K3l0HdnvmrqMgYl9EeQ
	CnAPvXPJVv2UzdveRQ6CMzf0TYAUpNFJXJwwVWnq3hnOoeCTJUB5oHfg8kx67KXbGiX7Ws8QriB
	3uL+yAiIpCQ==
X-Gm-Gg: AZFdTZdhYhjZa5m6HHVak8FyBbhSr38Wsep09/PgJY9RbAkol/wCDd4TQslxKNkH++9
	/qxsPKAHblj50az+Nb3USEET4LgGy9aQxdF9NR+3Smk8Qg2oSz2JZTZhvDrlIRsfKsrHdGfCKbU
	x1q1Y1PZBt1s6h8gMz85aUuE2w7M4BfuDQBvNmGo2fDj93UnPLmnioBq9BAhnPKZ/wJM9Op0Llm
	hU7JyNxQFo6REQr8WgclLSmRdrq3mUgUEZWWiI/48L5V23NcADo0IAQ1G0Ppm9Gleb47/ciGp6l
	TPBaguSLm05F74DR5B+GIanYu54hBdSLFUWyfFQkKVNJO/4so7N3KDkYw6JO/JekRDU5esDcgf7
	FAlRFHgH2BDEYE6CBOLq0KzgORM3sW36MoAidwXkjhvqO7zfJpL+DIy+QSC6tT2Zk9/BaouXZuB
	QaKEtvd8k6Ld8tDgORj0tZN4C0x/PkyUVt8cMB8BXJg6tYeGrWNabyC3Kt9okUhFGjBgbYFZu1m
	wFmryp0dmsP8awGBqZwzwKDVUZN+zep9b7nU37MV5ZMfcSH+g6B9brBO73k2lTsfBG3QUTJLCCD
	pH2B4ew7et/Wu0wzESGhnSRAIwrvQh3iyhT5WJY4TAt87fOWlkEek6kjKQvbz1YlQ/YgCww4sNZ
	Jt/WiF5ftxS+nZKMoxl5fLTUl
X-Received: by 2002:a17:907:3d05:b0:c56:c2ac:cd0f with SMTP id a640c23a62f3a-c59ea802451mr657141266b.11.1798134213778;
        Thu, 24 Dec 2026 09:43:33 -0800 (PST)
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com. [209.85.208.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca64dsm445114166b.15.2026.12.24.09.43.33
        for <linux-nfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 09:43:33 -0800 (PST)
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso3388836a12.2
        for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 09:43:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHuF6c0cljnWRww6mvsOs94W28WsNdLXcKCdNxNL1RCfj9kflBe5Y0SFpeJPYRjjbqP1vmzltaDCsk=@vger.kernel.org
X-Received: by 2002:a05:6402:1f0b:b0:6d2:72f5:2ac3 with SMTP id
 4fb4d7f45d1cf-6d300275d9cmr4911654a12.34.1798134213130; Thu, 24 Dec 2026
 09:43:33 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org>
 <CAHk-=wi7UjOGpZo25=pBqwdT2bZmHk7j9AJ-eD7ehuCZZ-zbHg@mail.gmail.com>
 <gmail-patch-my0q4mnq.r44ax03t45gu@linux-foundation.org> <67522afd2898fa807fb6145bdc2b39de08e4186b.camel@kernel.org>
In-Reply-To: <67522afd2898fa807fb6145bdc2b39de08e4186b.camel@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 24 Dec 2026 09:43:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg1-Wv1crM4dgAKjen8t+a+r51cs7=yzWVS3xnnKSwHkA@mail.gmail.com>
X-Gm-Features: Aa3M54r1epmi116j1f3S_FJFF6z_pbce7hc8ostKVyaD_st4BEh5j8p2X83KNh0
Message-ID: <CAHk-=wg1-Wv1crM4dgAKjen8t+a+r51cs7=yzWVS3xnnKSwHkA@mail.gmail.com>
Subject: Re: [GIT PULL] Please pull NFS client changes for Linux 7.5
To: Trond Myklebust <trondmy@kernel.org>
Cc: Anna Schumaker <anna@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Tim Menninger <tmenninger@everpuredata.com>, 
	Linux NFS mailing list <linux-nfs@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 24 Dec 2026 at 09:10, Trond Myklebust <trondmy@kernel.org> wrote:
>
> So... That bug looks like it could indeed happen, and the fix looks
> correct. However my own little helper points out that there is a second
> possible loop that would require an extra change to
> pnfs_clear_layoutreturn_info().

See, this is why I sent that patch out instead of committing it. I
just don't know the code.

I'm assuming you'll take care of it. It doesn't seem horribly urgent.

If you want me to just do it after all - with your suggested addition,
I can do it, but I'm just about to shut down for the holidays.

                 Linus
