Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995012;
	b=VFQAUTOoTPIrzWxE93VHWaBC9ljf8FQVW1SGNhZuhyp9ILOCBZ9GxQMpAuu+Yj2SK+CM
	 wE1CsIOdIWIm7ra3Fl25uH5wXm05ojtBe2gIQBY2+vzACdh8ts7KFXO0273hk1pg+EI5n
	 aaVJUUzHsrP1ZCi+jWEH1GMOHZW3fGvOGQuVy1KgTbEyjEjctz8IO56sHESLYanIPrT+9
	 hWGFPPkhXbLW9t8OZMjpGxNWQWVG9PCSPgOnHk42KPT9eLYd3q+ytV0bVjaIyFs5aCCWA
	 P+CmDTbvwC6ZJTxYdI2NWqb5SevQnZUx6RDtAKAmibYDdICS3pmjenJyvrNPk7fUDIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=WTIQR9NggaqgB7Rm4KwLE/DDhiYWM4oWp2mjAJGoHD0=;
	b=ex/8K2NBfMwswVPVKPIwUIcvUPiZnrQ7sRB8CKDRGadPpXOyTnq4ggk59g61qerGDN/w
	 HHVdKg+AVQQikB+o8Wmzg1yNOvqVqoaKzn/EQcrXC2JtjrPDdQrm3FtE2eWWlw1GaaLeA
	 5xUdnyUriul3EvvegPbGnSOTt2f/FODG1WGMLQbdEi8c3yTTn5pvbaEl0Mw5Ui8lkT208
	 X4FP1KBBcLyqHsd9Hrg/hW6H+I4eB+E10JqqeJORj6+CwNKbm8rvbXNQkT1S4Kc3W/HG4
	 /l8QaG3ZQW6kj4nvTWunahKXgOq+oPCjp+YDwli/KMyQ8EzB4/pen0G0qa2bQhpQAgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/0qBKc+";
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553D5606A327
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 23:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553D5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/0qBKc+
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4a76f0cce5fso4288080fac.2
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 15:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995011; x=1796599811; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WTIQR9NggaqgB7Rm4KwLE/DDhiYWM4oWp2mjAJGoHD0=;
        b=k/0qBKc+SfwrhTABiNNsFrCzurVmhBDAVijk1W4fZzq24zn7CbPCA9GkCqOrNnmBuU
         tvKlWH2BZLY2HwRZUueVc+1OZ2F04wIq3jGOfA9zp9kG47mPbYYzY+ArhVGoyt4VziF0
         guhHp7LINbsv4G/z4InCXEGkJg6CRM2eW8Qd9FR/M2H2N4FKStKUFH1WlndxrK2D3LGi
         y1wnyx8QCwWBGZM5z9gcvg8CQLsGzsWt278SSwjcjewHx/2NwnVrGjXlqSgHTnlKhqg6
         kfQgKFXOEJQ/wAV+Z3gFytKtZXkTMNiDs3fFLf0BzSpSuARpIG3AXtaJfm6dHLcw/T4h
         3V5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995011; x=1796599811;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WTIQR9NggaqgB7Rm4KwLE/DDhiYWM4oWp2mjAJGoHD0=;
        b=x0a57AcEm3F4MJYUNdBiQEZvJ561YiTvsucWlMgscCKHM4tZ45D7n7z8pSEi2knU9l
         x+4pe7lPEQY8j24uOMn/7D2EBNwIvc0u7kSCNmPQz6KPk79r7pMiE4pD4wC2fuuVuO6m
         TWTXuJsn3zAz+Ihs/ErBMgKt/Ya19ld1xLVTZlNFE/tpc0iaEV6UmG/hTK7l8a91cVtM
         nurogsjEXIBzllKiXXObOYrLgSkeV0EUoHPLQwZLHOfVTv1TVgGZNh22WKmp2idHmH/y
         ZNJKKG6DUJUdFQC76LtrXQbwyVD70AEatImI2pnzoeDS9m7h4gmIo9sfsI7JqClB9pNs
         8kuw==
X-Forwarded-Encrypted: i=1; AL+hErFvrEpVY7X460kvpeWegp7gDoSWcIcqyARcqrRGOnXkv1ox7P91CsgLyBN5x+VEH3epiPJXLvKv75c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LP6wFDht9Y9jk63S5reIL16kDZ8qQxxt/duzvyCY7Eb08E/p2
	r2MQLWgW5wTpfS3BZLygOPwSykE54BQV9FYv5wLpvFTjNFmG8Nky9Mg=
X-Gm-Gg: AZFdTZdBd+SNjAyUVs1IE4FwnCHvwZHQtJ9eYwyH1zdb65NIQFgPmpuOhjyhjWPaLDO
	zz5awwJCLAptQ/7LIXVqBZsz+JioT6kKodXKs7i+gV8i0/VlArKfhn3VXeAc7earYigVvIhseAR
	QHh2LyEW3wHrUydwHL83w7iHcjzgGkX2LfqCvHyv0XtMijJQp+89q2yifezSsXQTc51maPRR5QM
	UNh/4IV5jMRwUbtEnm4eLCr0e7Kb/dsCEhvVZkO1p2YV4+BZcWM003KcWMvNfyC9WExzekUjQuL
	o3cPQPMqM6EQLF1ye4dx6qAcOhYOa1jlqBeA+OArLQAMLcRWrygEHahuQGHkMhxyZZ30HchOmS3
	+5H1BPa/1nViTFTS2cWux2iVPu5h7bc4HoTz2Etmm3G52J7roQie9ebfOtjpmwqmWx0UtS4De5y
	ZBU+344fZv9ytzxhLvGyqcaHhJfaDe56lLdxWEeQvqnf1ohFFb3WIqXh9GJQ2LVPrFmY1ouQ4+r
	EWT7s4YO2DLl6ez2UbVCxJhv+FfhKCV3JhulUHrwNglrDC4VbqnCyCVSpq4juJyyoD2NzxLr+Nz
	W9+afWu5o5yPN7uGMvnq3LjL5LE4T+ECd/4K9BmEMn+YSRi5J/gSF1utsZ+D9yrKAJSxD1DNR9v
	hnkiXO1Xy1UVrrtqvMX5/NwiXIFqKkwikh8MEq3wu1hQYI/T1t2KF1BBrnHXiAwEr7ez8JE+6B+
	9hfwXFjyCze6WQ
X-Received: by 2002:a05:6870:e3c9:b0:45e:d1cd:5e80 with SMTP id 586e51a60fabf-4bc81b9b11emr29073465fac.9.1795995011341;
        Sun, 29 Nov 2026 15:30:11 -0800 (PST)
Received: from [192.168.75.157] (162-232-235-235.lightspeed.livnmi.sbcglobal.net. [162.232.235.235])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm26231594fac.8.2026.11.29.15.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:30:09 -0800 (PST)
Message-ID: <ac903d69faf4545d85500e8ecc8f8763b8879a88.camel@gmail.com>
Subject: Re: [PATCH v5 2/8] nfs: remove d_drop()/d_alloc_parallel() from
 nfs_atomic_open()
From: Trond Myklebust <trondmy@gmail.com>
To: neilb@ownmail.net
Cc: anna@kernel.org, jlayton@kernel.org, jonathan.flynn@hammerspace.com, 
	linux-nfs@vger.kernel.org
Date: Sun, 29 Nov 2026 18:30:08 -0500
In-Reply-To: <20261109005504.1804605-3-neilb@ownmail.net>
References: <20261109005504.1804605-3-neilb@ownmail.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 09 Nov 2026 11:52:31 +1100, NeilBrown <neilb@ownmail.net> wrote:
> We can achieve the same effect by causing ->d_revalidate to invalidate a
> negative dentry when LOOKUP_OPEN is set.  Doing this is consistent with
> the "close to open" caching semantics of NFS which requires the server
> to be queried whenever opening a file - cached information must not be
> trusted.

Close-to-open is about revalidating a file that we open.  It doesn't
require us to go to the server for a name that we have cached as not
existing.  Negative dentry caching is what lookupcache=3D controls, and the
default lookupcache=3Dall trusts negative entries until the parent
directory's cached attributes expire.

If we hold a directory delegation on the parent, there's no reason to
go to the server at all: the server has to recall the delegation before
another client can change the directory.

[ ... ]

> +=09if (flags & LOOKUP_OPEN)
> +=09=09/* close-to-open semantics require we go to the server
> +=09=09 * on each open.  By invalidating the dentry we
> +=09=09 * also ensure nfs_atomic_open() always has exclusive
> +=09=09 * access to the dentry.
> +=09=09 */
> +=09=09return 1;

This turns every open() of a missing name into an OPEN on NFSv4 and a
LOOKUP on NFSv2/v3, on every mount.  execve() also uses LOOKUP_OPEN, so
every $PATH miss in an NFS directory costs a round trip too.

Because the test sits ahead of nfs_check_verifier(), it ignores
lookupcache=3Dall and any directory delegation that we hold.  Today, with
a delegation, nfs_attribute_cache_expired() returns 0 and the cached
negative dentry is accepted without any RPC.

[ ... ]

> -=09if (!(open_flags & O_CREAT) && !d_in_lookup(dentry)) {
> -=09=09d_drop(dentry);
> -=09=09switched =3D true;
> -=09=09dentry =3D d_alloc_parallel(dentry->d_parent,
> -=09=09=09=09=09  &dentry->d_name);
> -=09=09if (IS_ERR(dentry))
> -=09=09=09return PTR_ERR(dentry);
> -=09=09if (unlikely(!d_in_lookup(dentry)))
> -=09=09=09return finish_no_open(file, dentry);
> -=09}

Do we need the ->d_revalidate change at all? Without O_CREAT, the only
hashed negative dentry that can reach nfs_atomic_open() is one that
lookup_open() found and that ->d_revalidate() has just accepted. Could
nfs_atomic_open() return -ENOENT for that dentry without touching it,
the way the O_DIRECTORY case earlier in nfs_atomic_open() already does?
That avoids both the d_alloc_parallel() and two opens racing in
d_splice_alias(), without a round trip.

The case that needs care is an O_CREAT open that lookup_open() downgrades
because of create_error (EROFS, or may_o_create() failing).  That dentry
was accepted with LOOKUP_CREATE set, so its verifier wasn't checked, but
the parent is held exclusively in that case.

[ ... ]

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
