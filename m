Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797093555;
	b=BpnjXGUw/4cpcRz22+AlR13/wSJCZ/PZS7tm47B5c1KdOfxLK5lkLxZGt9uSzAPWVl/8
	 FpVL9GjGIMMN9gzfwhKntrPKdp6WXpQK65B8rOrJvyLUAH1OsaUMrHcOmwWyu05pO6KU0
	 N8ZHnaJu0vpG9lmm9oKlfZUkdIqM3VSxM4cUietIMc14nf6XhEmTTz2VnuPjY0yTVIU+F
	 iXM4dkaj0oqk22hBDR7mwQFhR5epOh5Nl9gSNpNdwKueQQ6jYiGpMuE/vQzN0QEspu2mW
	 bLtZAKdv3GkV2RdotrotMdH4bytuiHZX2KkLan+3XpPe6GYXEKxXD18F1lFObiDs8MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
	b=J/1GVnPXR7NvNLARxQWyqkLiSl7q7Vyfxam9SX/Z/jnq1nZ/9blcyyXM9lbBGoqivMjB
	 t9fDFRV9ssdqfnryDZwk4+3g9njWeZpOxA0/R6xyBUjQslQV+T+pG4PA6I9dIy2QX/igf
	 7bsmgSkba5Hvw53QP3JcTnkB9SEEq9YSUY717DKswPijv2pQHKbP8XjAMqP/Auy2uyNBK
	 9r2e5X/BNGPLa1KuOh+CJ5c6mxr9+fJVwqYGmT/D9vTRxvmUk7a6GVofUJusIvi4v1IiU
	 gRBN5gJvUbu9HTuP1jjVenuRvfcr6h4rr6yDnm+qTXzdwHvKRHW3SZVGrX7bVItaV0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9552E606A31A
	for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 16:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9552E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c413d329e7so240575a12.2
        for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 08:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797093553; cv=none;
        d=google.com; s=arc-20260327;
        b=c+vWwlQz9XRvBTi57dsR8c1C4OMknYzbETOdm76farKn6htwhtODc0MXRZP70ymV5/
         MsQEwPmJgVkuKA+pYx7dZ40Kz3Hnvr6qLB2TChVcj5f42D0656vS+y/A+CILNLE71pTM
         fSGN9L+PenmNmWryZd4IKwvoxZwI41StmeYS60e9S5C0vastSh2uC3bNG5xDGfmpNr0z
         UDnhgn55BZL5BgDDlKscSdtXkoBA7+jl5t9gHi2r/89rL7NpYzCj3OPOf4kCliEobWc0
         piDq0f8X43iSwxlwaXFzQ50yzWohVGh6g/R+FEJCTjlYY8G46v70JAc8c2BucehLt3gJ
         I38g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        fh=CFAuwDfHz+5qPe/F6cQeL1iABjdEFJ0gEjSlVpNDgFo=;
        b=GmnOFR1a4HcXu33+heBjVB6r7cyfhFrNq7HoGRu2qJiicX9uJEJSTzi8GMPMhsEmCT
         QCsRdFVymvZgerwJMvG5JDcvelHa0FwNlN2u/a12eu5Gej+/3dhZLKFgHY9Gal21fwCu
         X6kcu3XywzuibmMCcZnkseJvLfPqhd2wI06Aq9F61s9KLpB9M/u2AyPYorOr9RdU9Q3S
         DfIX/uqWN6y4bSZ5mlTNDrKYIMVukmKsxkredZoMQehhlE+ebe4ms97ZtEahqh+gzgme
         j8JXIYAKERi92gIfcRv8yFjq5K3HrFuykN6cc238Wq2PnGeexMnFRTcgnz7NWNclJhfZ
         Ez/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093553; x=1797698353; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=la+ZZYwSoNSySr6wWppABvj6LMfu4WWn5NnxKjlRM0xQLL+iVTTSDYKVBcMeDXvWBM
         bz3f+BctxMLJk1rXiARz0TRSPlHY9O5xXe9d3vuy6Xs4SWFtICPuidowZ0rwnX/J+r/6
         1TwzykM8osBA9DdDAi6ICUwM9c1rz7P5mTWLe8LSHpt2kPt5FMGaugsO+PrGfoSpX4b0
         zvYJXOnTg6X9bNnSoZr/D60Q2AxmMTfOuy0SMKbVESPx1ZzI44gDwloGwUn9alDgHnpo
         fJ5Tp2YNAKOVPPnLUvxkqVC3V2qIL9T5GjgbAbNoPlC64hlsHU4xV0iuKK1Sl2dRnqru
         ZOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093553; x=1797698353;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=cR0iN7sRhukPMrKyVYf202PgQN9e7+E81WRiF108pHyeQwmmkAG8DtCjZG2fcdw9H9
         /oathAoDnO0ls/GotZmHZJNxRqDEqRWNgL2jgcoosrEcMEoiPLTMzdy6NAhXf1uTuexE
         A+fR9ZlUZ2q9EbHpFVHdznvs1VhixXhggIjBo8nmb1F+NF339GRbKsAzzR7TXZsVL1Xy
         k1HFpea01VihANy8au3chA4URChMErLvaJiA5z44+twHe55uzKBkjaiIsNJffkGuxfRM
         2mvpqDuLdvXigUHMIurjFUz/r1++MwSBHGo9pv9anDTCe0SBYy5Q1qM6GEGlxO2+msPB
         ZpQQ==
X-Forwarded-Encrypted: i=1; AL+hErGKCrXWxh9tRA7Oaq09obGNg2Dyuspx3DiGq33CxsYozn+I2hMbfpXgdGdd7ZBR8hqECrnWDBRZeFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG16bAbXbU/tlIZZVhudtRJz+fJtHvJ5lIRI97uaFakHJEGuIK
	9OEuxz/QrLS0kqa1n9e7Cf6mOKjLWZXm9M2mXQidFw1VTaSbdPG8vGnvqfR2x+4RkaEkfQBExiv
	/pVQWeQPohXlVg7V3qNyZDjNGuTedKc8=
X-Gm-Gg: AZFdTZc8MeV90tPLs8qmvy4qijXtEPWA7VajDv+PdX3m9dIKkZQVYb0YXPoeBFKTo0i
	v6LonJ3w0mHm/mZE2s9SKCnC1b+283Vx6XYyI9YRbNTfywSlMmtOCm7kBZdbXSHnrNTZInHquP+
	BCqvD2k8In2olh2CtLdRT2saJXbUILvWtIGd09Rh0P1drP4n65ZYlDNN0WifziqLuyhHgUVl8Mr
	lsCKC7xvJvsS13jrVXXKTnws1JeU4QJ9lEsynT9tTX3eCPp8p1K7cvRvMrLb4OF9U7ywpa3daRV
	Nciu114u9rMb9RD9CnoRofs29J2n9yCdhye7Mn6yOElnLdFrtAqy9FN0UkRmsHC7IMieP0Fqz/h
	hcJSPDVPqtFXP6NcFIfZ06QakFcbr+epMx4DU+sIwQUiVgJr/VBpYZmmTwHyzk/B4Z9NsPA==
X-Received: by 2002:a05:6402:90b:b0:6b7:b872:27a0 with SMTP id
 4fb4d7f45d1cf-6c3c58fc3e1mr638174a12.21.1797093552760; Sat, 12 Dec 2026
 08:39:12 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 17:39:01 +0100
X-Gm-Features: Aa3M54quFMqeV_uvHpb82bOvzbqTD8kjieoRRmgl3VYHZKxMpwonLI9AT0-cEo8
Message-ID: <CAOQ4uxi5Y3_jgt35JiVkAFOEmKnL0e7Q4Z68_tTkZRTdRBDoEQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: Chuck Lever <cel@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, Theodore Tso <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
> > 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>

Hi Chuck,

For my part, sorry for not noticing the linux-nfs spam, but for the most
part, I think this is definitely fsdevel material.

I did ask Koray to slow down a bit and do some offline review cycles
with me on github before getting back with v9 to the list.

I do have a request specifically from you though.

I have prepared a cleanup series to sort out some of the mess around
the semantics of the api and the new CASEFOLD xflags [1].

The main point is a change of behavior I wanted to run by you.
Moving FS_XFLAG_CASEFOLD out of FS_XFLAG_RDONLY_MASK
so that ext4 etc could set casefold also via the xflags api.

The fs where CASEFOLD cannot be changed already deal with chattr +F/-F,
and now apply the same rules to the xflags api, so a user trying to set
it may get an error rather than having the flag silently stripped by
the vfs.

Below is the full commit message of this change and a link to the cleanup
series.

Do you see any problem with this change?

Thanks,
Amir.



    fs: make FS_XFLAG_CASEFOLD writable via the xflags APIs

    Commit 3035e4454142 ("fs: Add case sensitivity flags to file_kattr")
    added FS_XFLAG_CASEFOLD as the counterpart of FS_CASEFOLD_FL, but made
    it read-only in FS_IOC_FSSETXATTR and file_setattr(), "keeping the new
    xflags strictly a reporting interface", while FS_CASEFOLD_FL can be
    changed with FS_IOC_SETFLAGS.

    There is no technical reason for that difference.  FS_XFLAG_RDONLY_MASK
    is meant for flags that are read-only on every filesystem.  Whether
    casefold can be changed depends on the filesystem: ext4 and f2fs can
    change it on empty directories, while on other filesystems it reflects
    the volume or mount state.  Those filesystems already accept an
    unchanged FS_CASEFOLD_FL and reject a change, because chattr writes back
    all the flags that it read, and the same applies to an xflags request,
    which the VFS translates to ->flags for them.

    Remove FS_XFLAG_CASEFOLD from FS_XFLAG_RDONLY_MASK and from the flags
    that are kept from the old attributes on an xflags request, so that
    FS_IOC_FSSETXATTR and file_setattr() can change casefold wherever
    FS_IOC_SETFLAGS can, with the same rules.  In the UAPI header, replace
    the block comments of the case handling flags, which say that
    FS_XFLAG_CASEFOLD is read-only, with trailing comments like those of
    the other flags, and mark FS_XFLAG_CASENONPRESERVING as read-only.

    A read-modify-write of the xflags passes the bit back unchanged, so it
    keeps the casefold state as before.  A request that sets or clears the
    bit, which was silently ignored until now, now changes casefold or
    fails with the same error as FS_IOC_SETFLAGS.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
