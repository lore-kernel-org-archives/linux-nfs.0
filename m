Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138540;
	b=HzzuKVZogYpkdWKTpiN9YoBFG+/aHk31kXR1AtuRzDjNAVdonxGAkzsOiaimNB33mmzM
	 6xN+ZSjr/17dPyqS0WLZDckKvHVLe1zsxCL0B3yNkOsVLCqKr6eBYIdRJKXm/7nx0BCDw
	 /kLWvURS0GUsILrOYylQlwm/00RSDegmt6T820h7+c9HxAi9fhihNxediobKVkFRmfFfj
	 HnKPYZqI0eBHFsJwsboy+gdl+k+Z4109gcrPenke0lGKVl51r7Q2KcBvjbe7yGeZjUJD6
	 yiOLYQ40s3J74ZSQVQuBO5rRwnzYPAhoYBc0+5BNudnEVKb7tD1TTSCQ6QDNC8hsbXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=VhQ2Sqsd0X3VKikyShyF6UoX2NaAbn7NmiVgcNiVoZ8=;
	b=h5ID2Zwr/EkF0SSyCRZit6RxHjuZOHbOJIJprL5k8of3flYasYBr2frHofOZ8vcHpYW1
	 t5PPBzwlgy187ze137VVrL7LPY7RtifSy26o5v9oOh1iKBJriZWF6x5xJ3CdjCNuLdC71
	 beinr61DK/L5ppB/LL6/eItAFhOta4mITFTBxVzr/lCExOzs8yuUGbzqKu7IJu175E7/k
	 MAvOVxKLU84H9o7RDzJCkVTPbxx6QcWwl2PSCRZTaux0Cm0XpLy7nLsD3lEtgJUGvFRwJ
	 4KKVsPXaHUWl/mWQoVwZO57rjnqgp00vopwPb7KtUWmMdwwEdNcLUg5o6lc4ggbbaPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=cBUvyQtW;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8EE606A31A
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 15:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F8EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=cBUvyQtW
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-843cf077f10so16228809a34.1
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 07:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796138539; x=1796743339; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VhQ2Sqsd0X3VKikyShyF6UoX2NaAbn7NmiVgcNiVoZ8=;
        b=cBUvyQtWbpOMopdprh/XDknOpNkBsrB5ttmBOPrfiJs5KVW4Q/aIZZGMfCDGNcOu2g
         8g+BhAy+iOAKIKHFlFsAw8vXdvxSjathlUH9pRrasyLMudzsYMmtZrkZf7GlNWmYxKHp
         mXQMdEiKUls4CBr/c9WRLf0rxRimxlGHHaGT3PSF6agdLzzF9jjuyk5Naqlwo/StZQAN
         QKG5tO0np3jYOcGsJYepCVh8tsAzlULWe5ERns9rjOMSR1IO9LT7IJ/39kA6+1r3dhYa
         3FWpCnuLDQGWyfPqykhvlkgUz4HkptvzwZXtTHm5sa6Dt7F+zI95JHENZMSk0PT2fNNP
         JXzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138539; x=1796743339;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VhQ2Sqsd0X3VKikyShyF6UoX2NaAbn7NmiVgcNiVoZ8=;
        b=Yo48KgXR8vkTMlzVuMroivj8M7tBCpshBgY+GwmZC1bHJTZshlDo4sZTHPH0hqSwyi
         JrQ6kGXVT/ouBV8IJfClSzP6Duh3ahY37EoFrtlcbFQuhgF2kV5woWn/cTi96cN3k/aQ
         3Y5OmFn491cqr+mbR40NO77BVZaEo6ytglZOZCJGiitGXlb48Ce2GbBKkzAKdTyQ6RJH
         pkLDv2XcDBW/KqAex2PByNreQHcIWQnnB1u2u9u98U0AeGEImpJ/naevGzMeGhIxNpV6
         7DbGnjpk8HlMjYS5VoPT7l6JSbmH4n2Dr86rjvImY7id21zvgokza9Y4NY7c0L4Wf+li
         iYAg==
X-Forwarded-Encrypted: i=1; AL+hErGuFncUgAMd2/SPk+FRKdrYwtsGbObG7GttXhmXjaZdQ9PN7fRE4JS+JrZH6TrrKDIZghbTS6vH3ss=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SJbtux2JbFbYHdTJ7vbGaK6e4grIAR/CHEh73iWdHOkgcO9pn
	f0OwQyeT1emImCwEwH3bZ/dIiZzCv6ntPvbvPNejFC3h+m3HbkqUlrl5USvYlRW90Mmt7GnXTp2
	7Xydk
X-Gm-Gg: AZFdTZe4IJB3ffSaQmBpLiq4S6foIagGKoxXpfaeMqveqU6TzJiCoXhb3K4VtFXq/Yu
	JFDCpHuKxpfBXk1WcakW8NHrMp1UnfmiKuSgfcgDxXMxPVLJV7fpIY/jwlLpEbAqN/IgmZNlXor
	iAhdYHoadzhqbRLFkjU+ZZeKB61ILsPkoc/fExXVkAEiIvT/hxRMCWWSA/s/9XyeZNLwHQ4ImdW
	AzMlYVIgCGWZi+kP66ULJQhTKP4+TEYsEDv2S+G9RdaR3TT0wX+bn7c0BYhg07QwnW0df/ezM2B
	gEpy0BGLuKsL+04UCD6HozAcsLaI6UAP+P79kDgtKxgb1sPlyBW51ADwexltUte9IuW8uKR4+51
	pzt+xcr2XYogAghjHKPgoxTvCWlEgz8M612mEgHcGacPbELlHnXSCz3HeJR7wGp0Hrot4jo6zKr
	G8aCfj2Qj2vSkENcZqf4nL7Lu1Gq/H7LyXmO+qaIay/dxqUAJnTQ6LeVORZupQ3mtxxECAGQg3Q
	zSlo2MzeI23Lp4YJbCUMU4PkYrs3FQWUuqd0WjqgU1I/k4YZYl9Io1jeLnFOoSxRhMPDFrWAqHE
	LHGeqr7De53mBGTl24DVyKnqBWulStyYl6O1bj+0gEReHpy69w==
X-Received: by 2002:a05:6820:1391:b0:71b:8969:9d1d with SMTP id 006d021491bc7-71b8969a594mr16287021eaf.31.1796138538858;
        Tue, 01 Dec 2026 07:22:18 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380b6f82sm23309126eaf.10.2026.12.01.07.22.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:22:18 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Benjamin Coddington <ben.coddington@hammerspace.com>
Cc: Trond Myklebust <trondmy@gmail.com>, Trond Myklebust <trondmy@kernel.org>,
 anna@kernel.org, snitzer@kernel.org, linux-nfs@vger.kernel.org
Subject: Re: [PATCH v3 5/6] pNFS: answer a file recall with NFS4ERR_DELAY
 while I/O drains
Date: Tue, 01 Dec 2026 10:22:16 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <8EEC53BB-F50F-4B59-B177-4A5D43DC56F8@hammerspace.com>
In-Reply-To: <51BECE43-C268-4BA8-BF5E-38CDB4C7C491@hammerspace.com>
References: <9a4784a439d540b7ffdba1c201fce5f87e351b1e.1793627813.git.bcodding@hammerspace.com>
 <e25aec7d635a3e9f3a59ca0d97ba9aff6ee5cacc.camel@gmail.com>
 <51BECE43-C268-4BA8-BF5E-38CDB4C7C491@hammerspace.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 30 Nov 2026, at 16:32, Benjamin Coddington wrote:

> The two cases need different fixes: the O_DIRECT writer
> waits on its own pg_lseg, so it has to put it before faulting in the
> next chunk.  For writeback, the reader could wait for the layout with
> the folio unlocked.  I'll send those ahead of a new version of this
> patch.

Hey Trond,

Putting pg_lseg isn't enough for O_DIRECT.  The earlier UNSTABLE chunks
leave lseg references in the dreq's commit buckets until the COMMIT,
which isn't sent until the scheduling loop finishes, so the writer still
waits on a recall that its own buckets are holding up.

The underlying problem is that any lseg reference holds off the recall,
including ones that aren't doing I/O and can block on a folio, a fault,
or a COMMIT that hasn't been scheduled.

I'm looking at counting I/O on the wire separately from the lseg refcount
and answering the recall from that count, so the descriptors and commit
buckets no longer hold it up.  That might also let writeback wait for a
layout with the folio locked, which bears on the nfs_wb_folio() question I
asked on the NO_IO_THRU_MDS series.

I'll hold off on the next version until I know whether that works out.

Ben
