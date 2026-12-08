Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748836;
	b=PY/L/dHLEPfNPuhIw46IofzVVE4Jg2Sr6Ke5LNUQ9VnGTZna6GIWULxJUQzpR72TZ/+o
	 GB4CSIMdVplqcbT5AxYSdaGJXVcBjvG72RGTfRY4AN2iVqqjhv1btI1XhwoZ12YqIG+qu
	 U6wFk0xOM9D2BSkjYLeSyrL9KEqd004AIHYaPzAKJTrgSGksM2ezBgtl0IXnkvGCW8H5P
	 vX3sG50l/DPn+71t3MnfIoe8Z37tP0+OR7GtcXx5EnMAS7kIfd+QIwgd/wWmSG6/y3IQk
	 UlFoByTtt9WRtZMWKh3JuVGUDRLSePwjPcphh4AU87KzFqdGnUPi91vqwlbQS5td5sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748836;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=a7LGky1aPjw+9mTyj59xikXK6alwD9ATiYwNY5VfyFY=;
	b=RfsPItgUrenS1/qvlDmywCK3pHvHznrT51Ut9U64E/0t3Z3Q+6Ta80NFjHG7FCW39GPU
	 QAaDWjnfaEArJ67hedDR0CL+OMe2d3pvXzxWJBzwRQllhZi6eXsXupJ10ebG2jldsSm2N
	 V1gDp5//O+TEskroJtzP3qTHUMkd5Ton0Vuom82qunFOhcGx5whnSaUAPp+qxKF93Vku1
	 mArV78S6sbQDrBc7KBHEcQMHV3ORdRdIe9sskDGdBjyx0yZubpiswvvSsREYNDxtJR/xp
	 cbRJirkG0YR/8H5l6t3k8m4xFebYVImOW1viKkXabLK2WVYp4dzIiaOjhoOqwVDuKsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e+3G7EOO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=esgbNJ4A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7698606A31D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 16:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7698606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e+3G7EOO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=esgbNJ4A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796748834;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a7LGky1aPjw+9mTyj59xikXK6alwD9ATiYwNY5VfyFY=;
	b=e+3G7EOOxi5kdZ+BolihfRbSXQEUuHy1ebsufzC6NjGCV/yzIFVrxKjlb/U9RHp69TZfBs
	wp4NwpQAF8V9VKaxwzzQJdwi0nP2ylve3C5UzD8avhqP+ysTwqQX1n0Uz9bJ+pQM0EXr7z
	QUIcHgO+vXczKS1vLWO6eOB8NPRE/ek=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-149-GwTXPbMtPjqSROn9-bpOvg-1; Tue, 8 Dec 2026 16:53:52 +0000
X-MC-Unique: GwTXPbMtPjqSROn9-bpOvg-1
X-Mimecast-MFC-AGG-ID: GwTXPbMtPjqSROn9-bpOvg_1796748832
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f045e399acso472005ad.2
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 08:53:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796748832; cv=none;
        d=google.com; s=arc-20260327;
        b=cv+bJ3cCDdE+E3fYEgiWdz3bPHr9ylOGCvg+3m8nqNSmjahb5noZQ4ukP0AmYgeTbO
         Dr6Y0ukTA/z4IEwEaSvIN6WWw5lUG1H53FBC2KFfDKqQL+VMeiXJ2p1rcFruaqEonZa2
         4TuuJi5WUu35r9Dl49OHZK1g74Jwv065VArZ4urhf6kfTQvxXDrBxr2rYYYPV7FQyn1F
         clBFEv4/gf7lvqKvmdKE/bTFeZw9t0vVZJ9I/2g5yJB4ZlsX3kv+9fd3SsMniLiqIxSk
         7zv8fzmVUxWtR034Lb/8Y5KAca5g/eQ2rSdZHH0YVEa8tAywRfCcWVmx/NkqsE8ZYy1z
         n3Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a7LGky1aPjw+9mTyj59xikXK6alwD9ATiYwNY5VfyFY=;
        fh=aCTmisGDl+DTupwqJrl46H9z8uKjLv/+BxrD4jUjpYE=;
        b=RD/qNflfcg+SJkik7iu23JcJ4cp4vWso9Pq7g242P4Jj2hVjkcDNcWlxj2uask+ljc
         ccsAwYCfBNep4Laffoh5C/uzbB/4pdUcnqaCSvDhEVZXNICPRsIedwYVYLe6vbq92J+Q
         Db/ugtDf7KlxDTlKiAKhVZd0kU7/vSKG31rNHar54KMKM88BYJRfa4L6uHoaf2zkf4H5
         n9kjL3RD7N+a03c23J1xTKrObJXERTSdFVvnyihxAhUAhfLO+CMixjYQrlYDXFU/nG0P
         sCtk6B4b40yvVGOXtH9bT8x7TLJrYnuJHKZmuL9lz2y1fULg8mcQzgCZbsobnORR/e8q
         +a4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796748832; x=1797353632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a7LGky1aPjw+9mTyj59xikXK6alwD9ATiYwNY5VfyFY=;
        b=esgbNJ4AQ8H3TjAF/avv7eM8TVHTd0I+npbw1VIoJgUqDr61bxb+OBIAy/ty4vYaxv
         DPQV4DdUUopiDUSaJWfW8vXpvBsA59Gu/1ly/SIJ6iXdrNYUQFavH6ZVDVs4PrV8E2dR
         QJhktDm6jpQ/aapv3IQhx78hpmbMkRkh/WY5bTV8B0WM0OTzsPIc76d6UXYVVscGcQQK
         JjOh65vrLjbbdvJ3gArudaSpzvM8PFvJVfY5oOtVF9lb00G0+hha3zgwlzhDApqpwi3S
         ssHWbG8oAUFrebL8i2aJJ6yfXYYIm+DmBUrvkdsoWsFxu4N1rq5HSnEMUlPjYFm0Lqvv
         fXuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748832; x=1797353632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7LGky1aPjw+9mTyj59xikXK6alwD9ATiYwNY5VfyFY=;
        b=jM4YSW41QqF+eDfjWmB3pQqQ/gP9X47LXNsA+dbZ3mJyPb103by2DGVdGF5MHaN2sk
         tN5F8pr2mbk+ENlYhtn4KLgIkTLgsj3kPIDiNz2gWbopGdYY2+PWnbFVGYJBNYTi7Zxi
         Wov74/qSM/bNBcgMXBjpsOZF8Cn1zWPUVhRn7B7SPKXpIhbsfPJaqh7idTrku/+sbG1y
         TryuHaX5yXG2cJKz6E5Lvu+OhAyskwoCK4fyb1omZWUkmnfP+SyoEXFIqNmN14Mek82w
         xopWhQMgzTN98Ikr+S5NIk4y8Q0X5p/4uWk1UiqbGIQzYIU32rpC1tV9kpv+W5aVCvY9
         fplg==
X-Forwarded-Encrypted: i=1; AL+hErFOwBvs5/g/TP9U7lJuRnHSkFAOw82onExEcGJEXSgBmiVSTvHL4kT++L1QrGvBFVrErX/o5I6kBS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSgiedM4FL3bC58ZIgNVedgCFHjZTJa8b70Q/UfW+OtSi9xETA
	LWQONrk22QG/0lmscKP/YWjFTIxo+k2NO0FMtAtp8ge9txT2lXROgEZDUPLmsodP3VfpkttRN0U
	k32x5GY8TtdRff2+Mv8jJsTNgQxz10giWd9BPnOG2OB1DHNHOI8VoJk5MeToOrO0/8tZPhwt7Bk
	HVI5NHhx+iLWhNIOvW1wkOcrY0WTVfiewGDyBMMjNXgIQftns=
X-Gm-Gg: AZFdTZeR5eKaKSLnFejIAFE1PNPzUmRh2nC7ef2OCssBL3D1dgKEwmT7Hp5k01SSz7x
	RU/uugJtc0ho5xuIVwX9dzk21T/jzHfhy3vg50PXqfJuQWBgj07xwEqbJeHnncoZL7n/lpWbPkf
	6NlTJ/w269IhlytESoJ/IZTz0LmA9jPMtJe6urTggeqJCtBQ+XBUhL53vwYDrABRRDhIZMQjm5n
	167MTTRp32CkuuDow==
X-Received: by 2002:a17:902:dacf:b0:2d7:107c:917b with SMTP id d9443c01a7336-2f1b9bec464mr147739205ad.0.1796748831583;
        Tue, 08 Dec 2026 08:53:51 -0800 (PST)
X-Received: by 2002:a17:902:dacf:b0:2d7:107c:917b with SMTP id
 d9443c01a7336-2f1b9bec464mr147739015ad.0.1796748831129; Tue, 08 Dec 2026
 08:53:51 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118125135.1991518-1-aekande@redhat.com>
In-Reply-To: <20261118125135.1991518-1-aekande@redhat.com>
From: Abhinandan Ekande <aekande@redhat.com>
Date: Tue, 8 Dec 2026 22:23:40 +0530
X-Gm-Features: Aa3M54pefK9ApMzkj-q_3E8V7HFFoZEOm1IesjeJloUJB-twAxQXAK92fDERNRw
Message-ID: <CAC-M1sqWFZAhXPAP-8nzdWjPYGizA9Q5sP3KWsOrOi0yipQSmg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] NFS: Fix netfs read subrequest range, retry
 accounting and fallback handling
To: trondmy@kernel.org, anna@kernel.org
Cc: dhowells@redhat.com, linux-nfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I've started a separate thread for patch 3. For patches 1 and 2 in this
series, please let me know if there are any objections or comments.

Thanks,
Abhi.

On Wed, Nov 18, 2026 at 6:21=E2=80=AFPM Abhinandan Ekande <aekande@redhat.c=
om> wrote:
>
> This version fixes an issue that Sashiko's review pointed out.
>
> While addressing an issue where netfs repeatedly reads whole folios when
> rsize is smaller than the folio size, two additional pre-existing bugs
> were identified in the NFS netfs read path: subrequest retry byte
> accounting and legacy read fallback handling.
>
> This series fixes all three issues:
> - Patch 1 fixes an accounting bug in nfs_netfs_put(): it assigns the
>   current ->issue_read() call's byte count to sreq->transferred instead o=
f
>   adding to it, discarding progress from an earlier attempt such as a
>   partial cache read, so the subrequest under-reports what it holds.
>   Accumulate instead, with the existing min_t() clamp now bounding the
>   cumulative total.
> - Patch 2 ensures nfs_netfs_issue_read() requests only the subrequest's
>   byte range rather than repeatedly submitting the whole folio.
> - Patch 3 restricts the legacy nfs_do_read_folio() fallback in
>   nfs_read_folio() to -ENOBUFS (when fscache is absent), avoiding a
>   fallback read on an already unlocked folio when netfs_read_folio()
>   fails with other errors.
>
> Notes on v2 review comments from Sashiko[2]:
> 1. Fallback path in nfs_read_folio() when netfs_read_folio() fails:
>    This pre-existing issue is addressed by patch 3, which restricts the
>    nfs_do_read_folio() fallback to -ENOBUFS.
> 2. Unaligned range / past-EOF zero-fill in patch 2:
>    - pNFS block/SCSI layout: Neither the sub-page offset BUG_ON() nor the
>      EOF tail overwrite is observable today because pNFS block/SCSI
>      layout with fscache enabled cannot complete any buffered reads.
>      That alignment check can be addressed when block/SCSI layout is
>      updated to support netfs/fscache.
>    - Past-EOF zero-fill and concurrent i_size growth: netfs has no
>      ordering between an inline NETFS_FILL_WITH_ZEROES subrequest and an
>      async over-read past rreq->i_size; the pre-patch behavior was
>      partial and rsize dependent. Once the client notices the i_size
>      growth, nfs_update_inode() sets NFS_INO_INVALID_DATA, ensuring the
>      next revalidation invalidates both the folio and fscache. Keeping
>      nfs_netfs_issue_read() strictly within the subrequest's byte range
>      avoids violating netfs's subrequest ownership.
>
> Changes in v3:
> - Added patch 3 to restrict the legacy read fallback in nfs_read_folio()
>   to -ENOBUFS, following review feedback from Sashiko[2].
> - Patch 1 and patch 2 are unchanged from v2.
> - Link to v2: https://lore.kernel.org/all/20261030061138.237833-1-aekande=
@redhat.com/
>
> Changes in v2:
> - Added patch 1 to fix sreq->transferred accumulation on completion,
>   following review feedback from Sashiko[1].
> - Patch 2 is unchanged from v1.
>
> [1] https://sashiko.dev/#/patchset/20261027053444.32012-1-aekande%40redha=
t.com
> [2] https://sashiko.dev/#/patchset/20261030061138.237833-1-aekande%40redh=
at.com
>
> Abhinandan Ekande (3):
>   NFS: Accumulate transferred bytes on netfs read completion
>   NFS: honour the netfs subrequest range when issuing reads
>   NFS: only fall back to the legacy read path when fscache is absent
>
>  fs/nfs/fscache.c  | 21 +++++++++++++----
>  fs/nfs/fscache.h  |  1 +
>  fs/nfs/internal.h |  4 ++++
>  fs/nfs/read.c     | 58 ++++++++++++++++++++++++++++++-----------------
>  4 files changed, 59 insertions(+), 25 deletions(-)
>
> --
> 2.55.0
>
