Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317406;
	b=Mt6A/mxp6MBf7yCKiMjBXvtGikA5iYxnKRx6Aygj+5glfDfVMmMNKLsAFdyz9JQ4yNZv
	 07lw97AlKYux6zMRPAvTWQxOAzU0r826kxrRPAyne2Zg0k+rIpJdaN+c7tSus/LhuZB+c
	 XHroMLdXp8aq5fY0ZmVWSRmf6tXqlQZtcz6b/HcByLhqIkuSNBAl6I+1lsRxXaDQ415fD
	 AC8MS3Y3u089ZWiVldJyVWT3LGUegGnq4p1temfMES76kgkrgpe6fWt7VrkPbuF34gGHx
	 pIHZWDoVYYQXwzfVZnYcG3c8SukowrKkaG8Bv5OvndKewKcarKETCZ4aYlQPIym05oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
	b=PDkSOgYIznIbWZcx/HVS15+5+k+fQBXjPvEF72fCGIsXDRhZmSDRF8hUsV9WjQ5B2eRR
	 Spp8l7qD6L8BRTsuoCFJ91aZtNiUtdhYFCInfc1rl0lwENnk0lI8qFE9jPLR6vqbhEGcC
	 vFy6So045NaLKAEKIgod64yGSq92X2OPl73AzXNdSjl4cXEUjVlwDqaPuM678lj9h+rUu
	 MbFabSw2ymCK6Uem69En2YutvRpaKs3yM411uw4jn6gCTv8WRhgQlYYtS9C4VmQnZbeUr
	 ACDr2GOwL1u/aT2uz7DVankOZNN5KAiMR0dyBUw7qIYngZaTOcqAJNhv5z/MoQ7JJ/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOPiOB1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E3F606A6B9
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E3F606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOPiOB1p
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1609987a12.3
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 09:03:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317404; cv=none;
        d=google.com; s=arc-20260327;
        b=fGrRlVItMkm09sMhUbRaRqZIElZ/1O/kwaPDi3UmtEs08x5xatx+h0g4ZK9Pkt7fi8
         D/UqVjB3gqkoEkg1q1y+nrbV/0mJ5aYx0CbJgIwb30R9I0c6sBWHAeRlNeS2/fnuWd0V
         pOi6QvJemSLVbWRRFJgz2CP1+3dvVAKoN/tOvxRy+U+95Fqw2acqAV8xkVqK3QiwOhy0
         vxAm2meqRv5U6dvv9kRwq/OWpnPnY1JjunhLwR2V1PT/WRtVmsna4M8sKqS5btRSv1zX
         zHUqZU45m3qpy+736JNz9JefV//r68Zct232rp0t4IQ0ixSeCwC7VujhAP33gYsxh8u4
         4AgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        fh=mrUjF2gGjPRGMFda6EAesMUBzfOsJxnHnUZhtfw4pxw=;
        b=A2MnqsJ4HfPi4eys9XkZcZvponUdvrqvb3adY1pXi0yK6WBzbPe5zChf+0ztq8amX+
         dlj/YP5LdxAQKcHu+ahpKOJdDC/9mo0bLnk+FJcRqSz6SDC5BH+VCwTavNKKbGomFjcG
         4naq4tae+mkpRXlaYU64NlgROEbIfsnCtO3HS0mgDmU/Zycyd1pYRdK+5kB+9FRSwyYH
         zN25jiHFv5D9LP+F3bD2PvhC6dK9NbMGrbZ71FqJao9ksGCLDHEIvIjxWMG+POmGHxrs
         Cdvs7Z4ZOuropq4TCniuMo6GypbTvjjWBqZfmw596m806zMvChbpBgNDI27b9yyzTSyy
         EBkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317404; x=1796922204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=xOPiOB1psx4z4WTbEt8msalo0o4oHviQHdHixNFbIQtfODDRHoOIlOkbGz5BPCujzR
         YpWvs0mTMWy1Oi2pRQcqDC+nCTJUrKZGpnH8yqJGTTt8D10aMLDXzWEcVwyy84MU4ovT
         ZnaRWR4IP3LUuGwhsNRyrcTLz677C9b3JYq7BJFYQkfxFhHrofcdQl+DzGXvlBowE1+f
         2jyDTvRryGUXxD/EPQ6k8Yjk4p0V7S/sJ8H8QxqasbbhQ1w/CP6WHx7izARm5Rz5Tzau
         UzOtatxfZilIWzd74joR/iVLXX+ND9AAe4PUjOV+t6hWkz2NhcR95mNLkw2a5cEIc3DY
         ubBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317404; x=1796922204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=SOWDiNJS7XVOGC3uqS1n5r9Xf1QFk8kwe8Q1jN+oY6mXBjFVgqWoZZMVMXM/WNk3B5
         d/wNElPzxA8/g2p0hVLWrCTBAVXpZq379QsVQozaAF8sYGO8QRNrf6HTUC9+t7Zx5x4M
         JzGZJVOLAD0yy+p0c9L3Xaal7Yz/Y2kaPvqGj3BmtBX56sNvrCw5bpyN2hHd/wiKZreR
         e7fQxET6ZZtau9ObJevNpUtxD3fSAUTZTHrQMtWxKaa5LoGERW5J8yQ86RurRGKcQOaP
         0jO0fpvVe8dBcgBfGmRQgD/dv+hJ4G2nu6kZG3c9ZznqcvOLl7BAUqMWThIHCVIRzqzM
         2c4Q==
X-Forwarded-Encrypted: i=1; AL+hErHWBwWKjh3OJswDgD1M79en2Jneq+MpZLDlLTJ2gZeiwmr3xEI6IlpNw6Fj+/fGN2ATStKu+vXSDxU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9A4u+ShnlBaOtfTBdO7rQqalmKinOU2AI/B7Tqas1lybTfyt0s
	3+nMabgkxoIkzggaQbnCh/IgS/gu/Qj+JnobbdQeDAUbyN06p0UKODrApfbUJL2sfmTfRnsBtlk
	lcWI0EAjLfA85ipCHcE7va6pQ8W7vZgU=
X-Gm-Gg: AZFdTZd+fMua5DLHr1/P23zbDnCtEix+NaXWuWdonUYySYyjrY0B9TbWcQ5jyKykDjK
	Zo5gSVHVuvEH7u6FdXiOX8O2likt438weQAd/zFLwv1z87iRXBBfVYL5jn91GhdVDDd3A2yXw0C
	VrrF2jkcbgBCzDb16e8BMJWKSiHb1wW1lNnloPtn9IhiA2uTQIkXtpQcN7fdRrjs6ut7yjjlnTS
	qOhLVwZO2I3jj0pW0EuWgVg3Zs5WZ7DZeYtYjlZhzYv7M7xqwR5MElV6ankb/+MNSt2knxGJ7Fr
	ml5h/oVi5CLnSchyj9pLYmmRnyUTT39CEZcpLNGUc7HFf5nXx8OXVAnXSf5Esw1yiF7jYzVBieC
	Q7aA6GFRfJD6zDxcP7CizVzUCh+2zPWrX4TTKiQyMspTI3RhUWiT2lU0102aeZA7ATdXfDHGdIA
	KEAH2ofxBPlUfiExc=
X-Received: by 2002:aa7:c717:0:b0:6bc:ab23:98e4 with SMTP id
 4fb4d7f45d1cf-6bcab2495cbmr1095842a12.6.1796317404067; Thu, 03 Dec 2026
 09:03:24 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-6-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-6-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 18:03:12 +0100
X-Gm-Features: Aa3M54rdGuS3kpzACdYkSpWKoWPQxmMAoNvvx7TK2XjRnSyfEPFT4D3ZO52PHXc
Message-ID: <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>
Subject: Re: [PATCH v4 5/7] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> xflags instead of FS_*_FL flags.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
>  1 file changed, 22 insertions(+), 22 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..ca088e7d636b 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct=
 file_kattr *fa)
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 flags =3D 0;
> +       u32 xflags =3D 0;
>
>         if (NVolShutdown(ni->vol))
>                 return -EIO;
>
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               flags |=3D FS_COMPR_FL;
> +               xflags |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               flags |=3D FS_ENCRYPT_FL;
> +               xflags |=3D FS_XFLAG_ENCRYPT;
>         if (vi->i_flags & S_IMMUTABLE)
> -               flags |=3D FS_IMMUTABLE_FL;
> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>         if (vi->i_flags & S_APPEND)
> -               flags |=3D FS_APPEND_FL;
> +               xflags |=3D FS_XFLAG_APPEND;
>         if (vi->i_flags & S_NOATIME)
> -               flags |=3D FS_NOATIME_FL;
> +               xflags |=3D FS_XFLAG_NOATIME;
>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> -               flags |=3D FS_NODUMP_FL;
> +               xflags |=3D FS_XFLAG_NODUMP;
>         if (!NVolCaseSensitive(ni->vol))
> -               flags |=3D FS_CASEFOLD_FL;
> +               xflags |=3D FS_XFLAG_CASEFOLD;
>
> -       fileattr_fill_flags(fa, flags);
> +       fileattr_fill_xflags(fa, xflags);
>         return 0;
>  }
>
> @@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> +       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_N=
ODUMP |
> +                     FS_XFLAG_NOATIME;
>         u32 readonly =3D 0;
>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>         unsigned int new_fl =3D 0;
> @@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> +       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>                 return -EOPNOTSUPP;

This open coding is ugly see my comment in patch 6 about
fileattr_has_unsupported_fsx_flags().

>
>         /* chattr passes the unchanged read-only flags back to us too. */
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> +               readonly |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +               readonly |=3D FS_XFLAG_ENCRYPT;
> +       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCR=
YPT))
>                 return -EOPNOTSUPP;

There is a mid series regression here, which is fixed by patch 6:

Setting xflags for compressed files fails with EOPNOTSUPP
because vfs clear COMPR and ntfs does not allow clearing COMPR
on compressed files.

There is already a regression in patch 4 for encrypted files.
vfs clears ENCRYPT and ntfs does not allow this.

AKAICS, ntfs is the only filesystem that enforces those restrictions
so it is the only filesystem regressed by patch 4.

The fix is to include in patch 4 the fix to ntfs:

         /* chattr passes the unchanged read-only flags back to us too. */
        if (fa->flags_valid &&
            ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
                return -EOPNOTSUPP;

The if (fa->flags_valid && stays in patch 5 and goes away in patch 6.

Thanks,
Amir.
