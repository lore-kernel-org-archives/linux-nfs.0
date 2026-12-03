Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796318795;
	b=jQ3Jwmk355XNsbophRD0f9XO21kGRwaTQMjEyIcpNvPJ4H1CWMoOnuDwoIYtOtCVvqX2
	 iWXo6ACZdQORtIoBMCqHuvJp7BphsA0/PeMZxKr73d65uje8RRsOJverWISCZ3GPq4C03
	 m+6pPTxY+JnQ511oObZk1pP6iHDnZ51eMlTB7AdO9CVZT3BusPKxU4JuWt/AK7FzyYAVC
	 pZWeeYwSVGhSXdhQkZ/CZwpd4ldx2VE4t4thEsL84c4BYN7gEq0Rl40d6oTbwqiWM6KHt
	 6YEEu9a0+jMqGAfU4nfWotIilYwjrdkvSeXzzW+7/A1ZSiNWwuN8aB1xf61+mVoaROA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318795;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=AKfmHuuYpS4I7bu+ljo8YC0xITaVeuVhnpTyZoUoMOE=;
	b=IvUz6rYNqN5yfJxrtCyQvi4/ZvKVXlajLUGyF6eJfmIEiH9hZ+LojsEFCh4N04o2j+8W
	 xKSn17bW5T4ZOXoMl5nzF4Gp1Hxj+84t6oSYewU+WwoaDaA0CY8P4KtGC8v+68zGi4V2M
	 wXKISWTiXZWUS64KSaciCKHpqDCyQPOfTbxF0waxr+2AquylSCetpZByjHNtF2US61QTg
	 0tzy458SVwvT6oETDzYGIVMNcBST3KC8gxmQGd6ie6O3h09MEUp8Xkhn+KPEz6aJkizMh
	 UlG2Aj1n+bFmmTDeXShWQotgaoPQ9TXB2CEXoTWHLbL6FnV1RXzG6wD8vttiPYN4SgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d8nulyCj;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=htFJIocK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558AB606A322
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 17:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 558AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d8nulyCj;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=htFJIocK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796318794;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AKfmHuuYpS4I7bu+ljo8YC0xITaVeuVhnpTyZoUoMOE=;
	b=d8nulyCjA3R/GK3GmIyDgHViua3ce8ywkbwSeR3p6iIjnuXhASnpViGqdHhL/jdE8PUrTa
	vS7pusA+ZUTf5b5tZYu4Qv+p0UUH4gRmwlj9vKFktP19SMikr1WH6DiP7yiMInj/xc+kyv
	1XxaZYz96Y3jg76qhfR9rzXa1JISKU4=
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-674-vqoVwjZlOXSGHDkUXhDynA-1; Thu, 3 Dec 2026 17:26:32 +0000
X-MC-Unique: vqoVwjZlOXSGHDkUXhDynA-1
X-Mimecast-MFC-AGG-ID: vqoVwjZlOXSGHDkUXhDynA_1796318791
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b97460a133so40609b3a.3
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 09:26:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796318791; cv=none;
        d=google.com; s=arc-20260327;
        b=AlAe5ne1xJxb07fwipd2cP/b9GQsT/CWXXRFoBjakjLxV6GCKSil8VX+6VJUgCfuwK
         5xA/HBcMGg8jZWHjtVfZny0ZT+8uy6COZipLrXfS+PUBAcjEx2NRXDzUd0Xe+BccAZbN
         /i7Ni7uQa85ieujvOye5qBC/NBc1Xrbg4UmuutcIWHdOalf5eq5y/LcQ5XfZ1zAvMx4L
         chonhBexKBYBoxkt2crjJbWhGsdszMVWCgq3ScBDxGMYREJ2p2fAjASj611n5m961kxt
         B/wI/dHGgOMFLvGdAUFfdcve3bbNqQtu7XJ11XZYUfHLzZOekmrzVQgWUOcage5nW5ml
         XNdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AKfmHuuYpS4I7bu+ljo8YC0xITaVeuVhnpTyZoUoMOE=;
        fh=IPWVRF1s3+vycI9orx1JZrUSAkYCXqAhZrQNjs/5BV4=;
        b=qc2jj40QGFTkyRmIMZjAwuYqDXfu1OUjzosBqaz63G5B/aPc2WPHofQyDWWVD1j1a6
         lvsweoH1Np36bubIZvznwEJQDECDLZV2rc2TsQPDO8P9Rliax2rRDLc0I4JA1gIXywpJ
         2JNZvZy9eqgik4jcg9shhC1rj0T/XTsx29z1FeToED5HjhzVFo0octsMdBmaz56Flyyu
         Q9bs6GPrZMu4HIeP05KNLKPMQT6OlGTOlrsw1ZuHQMJQmIVE0vtgE92puKv+IJQRLXgL
         /blNEBZF7osVy9Qms6EMfIQAMYKJ3Z4EWOVS4sFB4DgBRCODjJVx1QcLvbfmC7akM4C5
         U90Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796318791; x=1796923591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AKfmHuuYpS4I7bu+ljo8YC0xITaVeuVhnpTyZoUoMOE=;
        b=htFJIocKAWsp+AVcR44G+1QSd7BSjnuu9iVnbUJ0kJ7oP7yRwGjmJJ2mYRWZeISCRp
         Dpw2nwsHg89wOByL14FQ36ZDXjLnnekBXrPo8lI9VahqYektQSI5qwm1ufWqJX6hqNbu
         ctaN3y5MID9HVyDIvPgAM9HESjPh1RlmkXMnZlsh5G8I7HI0OIbaiq146Q4qXpcnQ/NZ
         XfvKxr7veCEgnESwAMtyBCjREtNz1TJ9Ys+HMSju3yKSs5XwrRTzNfHuqdRI0LoKv9q3
         zz0FG+esA2dx+q5zr9xZn3ZUwO2yENGdTaPii1WKaSgmurdbuSDw+3d3N2IAXIzrnHB4
         /bTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318791; x=1796923591;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKfmHuuYpS4I7bu+ljo8YC0xITaVeuVhnpTyZoUoMOE=;
        b=jSECLvgTFOI0qcd6+hcEL6K6fbm983FDAecE+YXjC5Q6uIwLn3m1HbDSmQdQ6i1EX4
         jpS8HRzHFudaQyjiFmp0SU4wggW8dvwsCgBKIgnhlmhqFUtVy/iSxBQ37fpSKRVJ2hbT
         J891e0Nkgude3UXyvTue3edWvnyy0ayOHC7ON6WOwlz1pFcswJtJuCVH+wZXrmZHzgge
         4J8sK7hCt+b/6Dt/Doida72emi2W4JF0bNk8HQMvcUTI5ffmupT74bC/KyrysZUEhKoc
         ChSW3uIqvz1A52bF4J5NTvwKQzbs6xONnybVJACxYmCNOhUL4h9yMQ8qZz7KUYJf+2/b
         zQMA==
X-Forwarded-Encrypted: i=1; AL+hErFHCYI3fwzsrlaqs73+mbShmxpXD9myhQZ+iuw6YEK4ukwuriGj41kdndvRpaHjjMmDaECPnB/G1Sg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5j+R1qStIwTm99Qx51pP/2jhiUQlhpOQJ8RZifJwNJlK+KnLK
	OgHqqqR+p66/b2xqszSsaAs5fKTVQQHb7eSWR1m22wxdbS5Mfad2imjwWbqnWB28c/dm88sK1Dh
	ACMDjARC8Cf+MXmAwff/+7AcsCd8ZNZwPcTgxNFowf4LDGynLluG69zZSVvsWwq4RHcn3STuuS4
	TFa8tqMpcPxYT/ULy3eBq/mH235VRLGbhAxkxLj+OEKvM2Tq9Xmw==
X-Gm-Gg: AZFdTZfzJmSIFn7FQShPgRbXuQ9k3JOkpbVGnQ4jd5X+Lu77mE9VHs1ZzoIxlZkOLZV
	EoJvDWNQH6YdJKoSSTFR+FiaIq5SshouBVW49jn1Ad7xEEDGYNJy9C5f3xHgP+cjOD959vuE7fp
	6McwFv7Vdew3uMzcpHAib6rcKnEdC6ZNaRemCtr7FKFrYXRqLKJ25h3zptK5nyZg5aYuNoV0ysG
	XQKTkLdykic9ajHb8s=
X-Received: by 2002:a05:6a00:1d8a:b0:886:ead5:6d36 with SMTP id d2e1a72fcca58-8c87d11efc2mr34505664b3a.45.1796318791020;
        Thu, 03 Dec 2026 09:26:31 -0800 (PST)
X-Received: by 2002:a05:6a00:1d8a:b0:886:ead5:6d36 with SMTP id
 d2e1a72fcca58-8c87d11efc2mr34505653b3a.45.1796318790552; Thu, 03 Dec 2026
 09:26:30 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118125135.1991518-1-aekande@redhat.com> <20261118125135.1991518-4-aekande@redhat.com>
In-Reply-To: <20261118125135.1991518-4-aekande@redhat.com>
From: Abhinandan Ekande <aekande@redhat.com>
Date: Thu, 3 Dec 2026 22:56:19 +0530
X-Gm-Features: Aa3M54oYnmOCgxGXYe-waPVX710ZeY2K52BKm8Z3wgOYT9XxUZzdeyZaTTFoxps
Message-ID: <CAC-M1srzPADa1UZEEhqRNcx0n_tqFrJTx77YL8-KahV8WquL3Q@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] NFS: only fall back to the legacy read path when
 fscache is absent
To: trondmy@kernel.org, anna@kernel.org
Cc: dhowells@redhat.com, linux-nfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Trond,

I noticed this patch has been included in your testing branch.

For this patch agentic review flagged one issue as below:
Since commit c990057233d1 ("cachefiles: Don't rely on backing fs storage
map for most use cases") in v7.4-rc1, when a cookie is present
(cache !=3D NULL), netfs_read_folio() can still fail later inside
netfs_read_to_pagecache() -> netfs_read_query_cache() ->
cachefiles_query_occupancy() with -ENOBUFS (for example, if creating the
backing cachefile fails due to -ENOSPC or cache withdrawal while the
cookie is in FSCACHE_COOKIE_STATE_CREATING). On that failure path,
netfs_wait_for_read() unlocks the folio via netfs_unlock_abandoned_read_pag=
es()
and returns -ENOBUFS out of netfs_read_folio(), which still causes
nfs_read_folio() to fall into nfs_do_read_folio() with an already
unlocked folio.

Restricting the fallback to -ENOBUFS is therefore not sufficient. Should
I rework this to check for fscache cookie presence upfront and choose
between nfs_netfs_read_folio() and nfs_do_read_folio() directly without
falling back?

Sorry for the duplicates due to an email issue,

Thanks,
Abhi.


On Wed, Nov 18, 2026 at 6:21=E2=80=AFPM Abhinandan Ekande <aekande@redhat.c=
om> wrote:
>
> nfs_read_folio() tries the netfs read path first and falls back to the
> legacy path on any non-zero return:
>
>       ret =3D nfs_netfs_read_folio(file, folio);
>       if (ret)
>               ret =3D nfs_do_read_folio(file, folio);
>
> That fallback exists for inodes without an fscache cookie, where
> nfs_netfs_read_folio() returns -ENOBUFS before doing any work. Every
> other error also takes it, and that is a problem, because
> netfs_read_folio() unlocks the folio on all of its error exits,
> and failures during the read itself are unlocked by
> netfs_unlock_read_folio() during collection. Either way
> nfs_do_read_folio() is handed a already unlocked folio.
>
> nfs_do_read_folio() issues its READ RPCs anyway. Its
> folio_wait_locked_killable() returns immediately because there is no
> lock to wait on, so it returns 0 to the VFS while those RPCs are still
> in flight.
>
> Fix it by taking the fallback only for -ENOBUFS, the one case it was
> written for. nfs_netfs_read_folio() returns -ENOBUFS only from its own
> test for a missing cookie, before netfs_read_folio() is called, and
> netfs_read_folio() itself cannot return it: its single -ENOBUFS source,
> netfs_begin_cache_read(), is left out of the error set that aborts the
> read and instead falls through to an uncached read.
> nfs_readahead() needs no equivalent change, as nfs_netfs_readahead()
> returns only 0 or -ENOBUFS and its fallback is already restricted to
> the no-cookie case.
>
> Fixes: 000dbe0bec05 ("NFS: Convert buffered read paths to use netfs when =
fscache is enabled")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Abhinandan Ekande <aekande@redhat.com>
> ---
>  fs/nfs/read.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/nfs/read.c b/fs/nfs/read.c
> index 8d73fbd59d7f..61c803fb683c 100644
> --- a/fs/nfs/read.c
> +++ b/fs/nfs/read.c
> @@ -432,7 +432,7 @@ int nfs_read_folio(struct file *file, struct folio *f=
olio)
>                 goto out_unlock;
>
>         ret =3D nfs_netfs_read_folio(file, folio);
> -       if (ret)
> +       if (ret =3D=3D -ENOBUFS)
>                 ret =3D nfs_do_read_folio(file, folio);
>  out:
>         trace_nfs_aop_readpage_done(inode, pos, len, ret);
> --
> 2.55.0
>
