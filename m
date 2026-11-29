Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795987115;
	b=aoJnTaGqxL/ZGLhp+05GBvcgGB0DLkM1TZI7bmaR0pzpRJ7Tp7tNgUmW7W1z4WYNkUy8
	 F5zWOAvHWaoPpWYz1/cAXrpBtTXayPUyf5JCVZhW+aPYE7GHLCTfe1DO4agW0rgCiRn06
	 XYDEoWzkF/ilMZwvkx7yrg9TsrFBcVSp9ou8qg62eiCSu/mxb+AJKAem8GEchnttgIaDD
	 KQmFix7tzauGHWxG0SMmbdbM3i4NMjBeBb+4LSpFAl+zkVCdnDos58N2v39VruC0fodXS
	 gQdkRSQz/Crz3RR+f0vgFM0UWr8nWG9tmQ2w8eJC+wlUePS8KbZYyn7JMqQvsI8zCbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WWWSjmHRpo9XqztkS/vRdp/DGiVUNE3eVXwjAuOPVu4=;
	b=2vhM3diOkFfxtobaj9Jjgb4B/v6YhG4fNQ7EmFW/TOJfhwfRdJT8ODjXFFzgeLrzyc0h
	 gbiOwTnTil0TRx6gUKub6vX5u+CPg4Ug5iwp2OyiRQodBzxivYJi1lIY46QfTTFPMmjMx
	 GvhcBzHG/CpZcjfB6oGLZJwJyncD5rMp2UaWq8+UiM7H5BkvuhJTWaI78PfpXIjlX8ycV
	 9jEbpZCGKBomI0grnHNNxg9LB5yThQRa0AvpxU09oSFhqIzpON47s2LRFjgA7xjmImCWN
	 Ie89PwFyfAjfdUDEs0tbRSvPiIPhAoGYWbUtgo99UVKCu5s9vDlpQ+abxcMPAYD+wmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nlpmx4dI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1C0606A32F
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 21:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D1C0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nlpmx4dI
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b88bc47e23so12569576a12.2
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 13:18:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795987113; cv=none;
        d=google.com; s=arc-20260327;
        b=btnDek+YvabydyrJeciwo/xxCYhezBLlq1WAqxTGPPiz4gib5hl/2hRYOQqjUlPwMD
         XFsjLcpF9V1ugQDWmTSj2ZMspcRnf6U5sPKMkM05bQfbL4Yi3S25x2fYHkLilXRUcAo1
         34cXiTVUjS2J0Phmew7mcPW2/GfXOhbzRxVfOE2UmTjpRwgGNVlovBtbFGgdy6v3EVdM
         gWZDnCNIc0PcdlObO8ZPObv656KgYG2typHDw7We5NhWvyw2uP/lW/f6I4o7pE9cCLNl
         7kDF4HWuPj6chRgzebkvkV66p7VRYvncgTh7FsD2v4kSumqG69e8aIMxDQEH98AZwYLN
         GyrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WWWSjmHRpo9XqztkS/vRdp/DGiVUNE3eVXwjAuOPVu4=;
        fh=M0n0hfv5c+2my2agjnT0bGvADyGYzNCKajp3DhpeXIU=;
        b=ZyhWOcRRptO9YKrFuuYYTacXjSkI/qGTvnMkFjM9iPQZREN3A4CCD042v/blZW49n5
         Osa2Z6ALo06W6LFsHJaUu81gJ9nmPBOWv5u0A6t0jkmuqxEHM4gboQUYBIMYYmZy4h29
         rIru+uSR4yhI4KjxTeoQf5TbnLqOx+e2s4r1yA1MM2dNh37nMAJUXNdam84K53dvRCJb
         R6t5eVaOQIURi/vK7PUNR7kC+v/XyLZLOHiDeKyeEnfmza8nClNLkqskf3wb42bGXRk5
         i7dxEOcbw47hziqdXP5PqLT2DU8ODBiCNPgALMZpexCiHAvtx9G1GPU2vKDWmW7mhBD7
         yR6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987113; x=1796591913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WWWSjmHRpo9XqztkS/vRdp/DGiVUNE3eVXwjAuOPVu4=;
        b=Nlpmx4dIbA5/KzVhveTGnrf7ef1C27mtPFBXLvWE9PbDI68d7+j4egBmCH6U40kTo+
         Hb0a4SY+4ImSq+uDeDM11L7blCRWoEy2Yci3nSGkAlw/1LB8yRYsc5Hm+xhsgJY6JiQo
         q3Et3IBWUGAnOJjqZNamo8ea6VkvSv4bODBiY78kEMuuYZugHh0KdnXTvWsLR1nqTXkP
         xsK9lORXj4spkNXqiLZ3Is5/r7gkwfomhwmkh2ZONWFpKKoKmaeDX6QZIHjN99M6g7jo
         prxYLRxTeOxz/Ndyb+2v4eAZR4AovKJR0XV/uhXO542Iu7rKgtj7XR4NgVGWXOa+Hy93
         czRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987113; x=1796591913;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WWWSjmHRpo9XqztkS/vRdp/DGiVUNE3eVXwjAuOPVu4=;
        b=lzihMwTXc+qN8n5hcceywomSeQjY0T6c9a8VeWb2oPOq0m8nJaw/E51Cb50UgRZDDo
         yjxcPSkMyk5AZHDmbwYk4VkJdL/R3mmtjCWqzanG2BRKISi6d1sUjLRuYN2N3Dahd7Pq
         pGrzIOPmV41hKqMDmdQiQJpahCxbpUJTdX/y+1eh0z1EXy0qAXblbXxsiPpx1y3tau0B
         7l1XtCtLhavslqEomJ1KoJTlSHBlsPKkb2afzutk5WoyRQP3oxT3oaaY1vQS9u01Zc/a
         cMYVAaX7lIcKqpYFf35JCkvDop17jfwEg22XTQD5xzetRhuToo86cGqH6Jk3qGOgnHkO
         3R7g==
X-Forwarded-Encrypted: i=1; AL+hErE7uYkKJyq2E0ZVuUcoCojzuWRzn8O3ku8KwYn8Bwv5vEoLUNPsxo0BYXCayksa2WmmCe6wq4xhATg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xndhp/W5iKR2saOBXm2txreFMrKnA7EHISWFQA9iE+3Pz9DHo
	r0EaZ1flkYUokc5OHEGPWSNvHgpypvIL6dQivulYPbRkuEt9Q64CWGg7KeHSVIxdneflvtjArwQ
	aI+6M1Y9ViwqZHwmnFoTHjzctFeX4tbE=
X-Gm-Gg: AZFdTZfuLdw0MpPFFxXgHPrhVUNfMoVdsDMl3IopiEPYbA7ke1/bzbyv0633Kvtnw+4
	LB/WiiVhV69vc21nHWFnzFE3SzjTaUJaJTN1vY6HxADys3LSlQtyiXiL4t/v6ihINOp3zYHDFM8
	4FMVF4MX8DkLUu7BEXV9tIRncjgsitfG94zEp0nlmu0t1OhnqL9mxwf/PDUwCrKN+mwH73Kj+6g
	M2Gsl/nyNnkUcfWqaAoHwpI5cbFcFj+fw9uFm1k1w5OISpTPr51BWIPHbrlhTkOgHtJZMoaCZ4T
	0wTOqB97+QO49lIjGfmhZgdNTMXsgIQY0r2i8X8Wj8BiiaM30ZL55XyRSSej1slxonmVqRdtG3Y
	bjEQ+D/Mk0l7lMJJO3yvg9VKzjdmbDs8BSp0Ki2z8nSPNyk4qncXwOJo0xqleXqI8UkQyRw==
X-Received: by 2002:a05:6402:2411:b0:6ba:eaf2:156b with SMTP id
 4fb4d7f45d1cf-6baeb015a3emr14818196a12.38.1795987112251; Sun, 29 Nov 2026
 13:18:32 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-5-koray.fra@gmail.com>
 <CAOQ4uxhDteU-jEoTk4UvXqPh-Jb3VJSo42BRMZMPo2tiU=yzNQ@mail.gmail.com> <DN7VVT4M4YY9.4EUUP2I5N322@gmail.com>
In-Reply-To: <DN7VVT4M4YY9.4EUUP2I5N322@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 22:18:21 +0100
X-Gm-Features: Aa3M54rIvXioKd6VzbPT2DxlDe0eGsj_HjfE6HbmJGMr4Cx3XiA8CXTJZhb2FUM
Message-ID: <CAOQ4uxiP8yEV_t5LdnBA8OMcgbt5f1qXbaL_R=fF38t3Fcr4yQ@mail.gmail.com>
Subject: Re: [PATCH v3 4/5] ntfs: switch to the new xflags fileattr API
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

On Sun, Nov 29, 2026 at 6:51=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sun Nov 29, 2026 at 10:12 AM CET, Amir Goldstein wrote:
> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> Switch ntfs_fileattr_[gs]et() from the legacy FS_*_FL flags to the
> >> modern xflags (FS_XFLAG_*) fileattr API with masks.
> >>
> >> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11
> >
> > You know you are not required to add this tag anymore. Some vfs
> > maintainers would prefer that rather than specifying the model and
> > version of LLM to describe the how/what you used LLM in cover letter
> > or notes, which you already partly did.
> >
> > I know how much extensive personal effort you put into this patch set
> > and for me this work is a great example of human+LLM synergy, but new
> > reviewers don't know that if the scope of "Assisted-by" is not spelled =
out.
> >
> > So my recommendation is to drop it and add a small section in the cover=
 letter
> > about the essential role of LLM in auditing all the filesystems and all=
 the
> > possible UAPI compatibility issues with legacy UAPI and internal vfs ap=
i.
>
> Ok yeah that makes sense, I'll do like I actually wanted to do for the
> docs patch (but didn't do), remove the Assisted-by and explain briefly
> how I used it in either the cover letter or in the --- comments.
>
> > Otherwise, this is a very clean patch and very nice reference example o=
f
> > how to convert a filesystem to the new masks api.
>
> Thanks.
>
> > Some minor comments below
> >
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/ntfs/file.c | 109 ++++++++++++++++++++++++++----------------------=
-
> >>  1 file changed, 58 insertions(+), 51 deletions(-)
> >>
> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> >> index 50be49f4c913..34acf9333c41 100644
> >> --- a/fs/ntfs/file.c
> >> +++ b/fs/ntfs/file.c
> >> @@ -155,31 +155,38 @@ int ntfs_file_release(struct inode *vi, struct f=
ile *filp)
> >>   * @dentry: dentry to report the flags of
> >>   * @fa: filled in with the flags of @dentry
> >>   */
> >> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> >> +                       FS_XFLAG_CASEFOLD)
> >> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> >> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> >>  int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 flags =3D 0;
> >> +       u32 xflags =3D 0;
> >>
> >>         if (NVolShutdown(ni->vol))
> >>                 return -EIO;
> >>
> >>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> >> -               flags |=3D FS_COMPR_FL;
> >> +               xflags |=3D FS_XFLAG_COMPR;
> >>         if (NInoEncrypted(ni))
> >> -               flags |=3D FS_ENCRYPT_FL;
> >> +               xflags |=3D FS_XFLAG_ENCRYPT;
> >>         if (vi->i_flags & S_IMMUTABLE)
> >> -               flags |=3D FS_IMMUTABLE_FL;
> >> +               xflags |=3D FS_XFLAG_IMMUTABLE;
> >>         if (vi->i_flags & S_APPEND)
> >> -               flags |=3D FS_APPEND_FL;
> >> +               xflags |=3D FS_XFLAG_APPEND;
> >>         if (vi->i_flags & S_NOATIME)
> >> -               flags |=3D FS_NOATIME_FL;
> >> +               xflags |=3D FS_XFLAG_NOATIME;
> >>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> >> -               flags |=3D FS_NODUMP_FL;
> >> +               xflags |=3D FS_XFLAG_NODUMP;
> >>         if (!NVolCaseSensitive(ni->vol))
> >> -               flags |=3D FS_CASEFOLD_FL;
> >> +               xflags |=3D FS_XFLAG_CASEFOLD;
> >>
> >> -       fileattr_fill_flags(fa, flags);
> >> +       fileattr_fill_xflags(fa, xflags);
> >> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> >> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> >> +       fa->has_masks =3D true;
> >>         return 0;
> >>  }
> >>
> >> @@ -207,11 +214,9 @@ int ntfs_fileattr_set(const struct mnt_idmap *idm=
ap, struct dentry *dentry,
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL =
|
> >> -                     FS_NOATIME_FL;
> >> -       u32 readonly =3D 0;
> >> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >> -       unsigned int new_fl =3D 0;
> >> +       u32 linuxflags =3D ni->linuxflags;
> >> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> >> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> >>         bool forced_immutable;
> >>         int err;
> >>
> >> @@ -219,44 +224,46 @@ int ntfs_fileattr_set(const struct mnt_idmap *id=
map, struct dentry *dentry,
> >>         if (err)
> >>                 return err;
> >>
> >> -       if (fileattr_has_fsx(fa))
> >> -               return -EOPNOTSUPP;
> >
> > Something about this feels wrong, meaning that the filesystem should
> > protect itself
> > from getting called with the wrong fileattr and not fully rely on vfs
> > to do that.
> >
> > This over trust is probably part of the problems you see with overlayfs
> > and also creates problems with ksmbd over ntfs.
> >
> > We discussed at some point a replacement for this helper - I am
> > not sure what exactly it should be called or exactly doing and maybe
> > it even needs to WARN_ON_ONCE() if an internal caller passes
> > unexpected fa format, because this function now expects a certain fa fo=
rmat.
>
> Hmm, I'll think about the best way to go about that, if returning with
> -EINVAL or WARN_ON_ONCE() or both.
>

I will answer this below..

> Actually, inode_set_flags already does something like this:
>
>   void inode_set_flags(struct inode *inode, unsigned int flags,
>                      unsigned int mask)
>   {
>         WARN_ON_ONCE(flags & ~mask);
>         set_mask_bits(&inode->i_flags, mask, flags);
>   }
>
> >> -
> >> -       /* chattr passes the unchanged read-only flags back to us too.=
 */
> >> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> >> -               readonly |=3D FS_COMPR_FL;
> >> -       if (NInoEncrypted(ni))
> >> -               readonly |=3D FS_ENCRYPT_FL;
> >> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> >> -               return -EOPNOTSUPP;
> >> -       allowed |=3D readonly;
> >> -
> >> -       /* Case folding is a read-only, mount-wide property. */
> >> -       if (!NVolCaseSensitive(ni->vol))
> >> -               allowed |=3D FS_CASEFOLD_FL;
> >> -       if (fa->flags & ~allowed)
> >> -               return -EOPNOTSUPP;
> >
> > It is very surprising to see this hunk removed when reviewing the serie=
s
> > backwards ;)
> >
> > A commit should explain itself without relying on the reviewer keeping
> > context from previous patches, so the commit message needs to
> > explain why those protections were removed.
>
> Ah, yeah, I'll add it to the commit message.
>
> >
> >> -
> >> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> >> -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> >> -               return -EPERM;
> >> -
> >> -       if (fa->flags & FS_IMMUTABLE_FL) {
> >> -               new_fl |=3D S_IMMUTABLE;
> >> -               /* Do not persist an immutable bit derived from the mo=
unt. */
> >> -               if (!forced_immutable ||
> >> -                   (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> >> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> >> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> >> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> >> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_i=
mmutable)
> >> +                       return -EPERM;
> >> +
> >> +               mask_fl |=3D S_IMMUTABLE;
> >> +               if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> >> +                       new_fl |=3D S_IMMUTABLE;
> >> +                       /* Do not persist an immutable bit derived fro=
m the mount. */
> >> +                       if (!forced_immutable ||
> >> +                           (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABL=
E))
> >> +                               linuxflags |=3D NTFS_LINUXFLAGS_IMMUTA=
BLE;
> >> +               } else {
> >> +                       if (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE=
)
> >> +                               linuxflags &=3D ~NTFS_LINUXFLAGS_IMMUT=
ABLE;
> >> +               }
> >>         }
> >> -       if (fa->flags & FS_APPEND_FL) {
> >> -               new_fl |=3D S_APPEND;
> >> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> >> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> >> +               mask_fl |=3D S_APPEND;
> >> +               if (fa->fsx_xflags & FS_XFLAG_APPEND) {
> >> +                       new_fl |=3D S_APPEND;
> >> +                       linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> >> +               } else {
> >> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_APPEND;
> >> +               }
> >> +       }
> >> +       if (rw_user_mask & FS_XFLAG_NODUMP) {
> >> +               if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> >> +                       linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> >> +               else
> >> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NODUMP;
> >>         }
> >> -       if (fa->flags & FS_NODUMP_FL)
> >> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> >> -       if (fa->flags & FS_NOATIME_FL) {
> >> -               new_fl |=3D S_NOATIME;
> >> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> >> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> >> +               mask_fl |=3D S_NOATIME;
> >> +               if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> >> +                       new_fl |=3D S_NOATIME;
> >> +                       linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> >> +               } else {
> >> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NOATIME;
> >> +               }
> >>         }
> >
> >
> > It's a bummer that email review has so much diffstat for what is essent=
ially
> Yeah and that's why I love the --word-diff and --ignore-all-spaces option=
s.
> > indentation. Sometimes we need to accept that but I have a proposal
> > If you like it, maybe the diffstat will become even smaller.
> >
> >       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> >               mask_fl |=3D S_IMMUTABLE;
> >               linuxflags_mask |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> >       }
> >       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> >
> > [ no change here and no else ]
> >
> > ...
> >         err =3D ntfs_ea_set_linuxflags(vi, linuxflags & ~linuxflags_mas=
k);
> >
> > consistent with inode_set_flags(vi, new_fl, mask_fl);
> >
> > Whether fa->fsx_xflags check should be logically in the nested scope
> > is a matter of taste. I personally like better the smaller patch which
> > is easier to review, but it is not a must.
> >
> > Using linuxflags_mask instead of the else is definitely better IMO,
> > because it makes S_ flags and LINUXFLAGS handling consistent.
> >
> > WDYT?
>
> I tried it and with a preparatory patch that only switches ntfs to use
> xflags it looks very clean [1].

The separation looks very nice indeed!
but I would do this a bit differently. see below.

>
> While I logically prefer to have them in if blocks, the new approach
> also makes sense because it's now 1:1 with new_fl (since set_mask_bits
> called by inode_set_flags does the exact same ((old & ~mask) | new).
>
> Thanks,
> koraynilay
>
> > Thanks,
> > Amir.
>
> [1]:
>
> commit ccda307355008ba86354128d934f7ab97be62a96
> Author: koraynilay <koray.fra@gmail.com>
> Date:   Sun Nov 22 00:17:29 2026 +0100
>
>     ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
>
>     Add support for the new fileattr API with masks in ntfs_fileattr_get(=
)
>     and ntfs_fileattr_set().
>
>     This also allows us to remove checks for unsupported xflags, since VF=
S
>     will take care of that by using the rw and ro masks returned in
>     ntfs_fileattr_get().

Not enough that this is "taken care of by VFS" filesystem needs to
call a helper that asserts that the interface contract is respected.

>
>     Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 73 +++++++++++++++++++++++++++++++---------------------=
------
>  1 file changed, 39 insertions(+), 34 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index ca088e7d636b..0a45359f3a2a 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -155,6 +155,10 @@ int ntfs_file_release(struct inode *vi, struct file =
*filp)
>   * @dentry: dentry to report the flags of
>   * @fa: filled in with the flags of @dentry
>   */
> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> +                       FS_XFLAG_CASEFOLD)
> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
>  int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
>  {
>         struct inode *vi =3D d_inode(dentry);
> @@ -179,7 +183,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct f=
ile_kattr *fa)
>         if (!NVolCaseSensitive(ni->vol))
>                 xflags |=3D FS_XFLAG_CASEFOLD;
>
> -       fileattr_fill_xflags(fa, xflags);
> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +       fa->has_masks =3D true;
>         return 0;
>  }
>
> @@ -207,65 +213,64 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_N=
ODUMP |
> -                     FS_XFLAG_NOATIME;
> -       u32 readonly =3D 0;
> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -       unsigned int new_fl =3D 0;
> -       bool forced_immutable;
> +       u32 linuxflags =3D ni->linuxflags;
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> +       bool forced_immutable =3D false;
>         int err;
>
>         err =3D ntfs_emergency_state(ni->vol);
>         if (err)
>                 return err;
>
> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> -               return -EOPNOTSUPP;
> -
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_XFLAG_COMPR;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_XFLAG_ENCRYPT;
> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCR=
YPT))
> -               return -EOPNOTSUPP;
> -       allowed |=3D readonly;
> -
> -       /* Case folding is a read-only, mount-wide property. */
> -       if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_XFLAG_CASEFOLD;
> -       if (fa->fsx_xflags & ~allowed)
> -               return -EOPNOTSUPP;

           if (fileattr_has_unsupported_xflags(fa, NTFS_RO_XFLAGS,
NTFS_RW_XFLAGS))
                   return -EOPNOTSUPP;

Reviewer can see that all the open coded cruft above is replaced with a
generic helper that does exactly the same.

I don't care if it's _supported_ or _unsupported_ or some other name.
In any case, SET should not assume that the caller called GET
and did all the checks. It's just too much to assume.

I am not sure that vfs is always going to do GET before SET.
It simply does not make sense to do that IMO for
a caller that only asked to set one flag/value.

I am not asking you to make the GET before SET conditional
now, but asking to prepare for this eventuality.

All you need to do is that a converted filesystem set method has
some entry check for valid/supported fa.
This is both more readable and prepares for SET without GET.

> -
> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
> -               return -EPERM;
> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immu=
table)
> +                       return -EPERM;
>
> +               mask_fl |=3D S_IMMUTABLE;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>                 new_fl |=3D S_IMMUTABLE;
>                 /* Do not persist an immutable bit derived from the mount=
. */
>                 if (!forced_immutable ||
>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +                       new_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
> +
> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> +               mask_fl |=3D S_APPEND;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
>         if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>                 new_fl |=3D S_APPEND;
> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
> +
> +       if (rw_user_mask & FS_XFLAG_NODUMP)
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>         if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +
> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> +               mask_fl |=3D S_NOATIME;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>                 new_fl |=3D S_NOATIME;
> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>         }
>
>         mutex_lock(&ni->mrec_lock);
> -       err =3D ntfs_ea_set_linuxflags(vi, linuxflags);
> +       new_linuxflags |=3D linuxflags & ~mask_linuxflags;
> +       err =3D ntfs_ea_set_linuxflags(vi, new_linuxflags);
>         mutex_unlock(&ni->mrec_lock);
>         if (err)
>                 return err;
>
> -       inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
> +       inode_set_flags(vi, new_fl, mask_fl);
>         inode_set_ctime_current(vi);
>         mark_inode_dirty(vi);
>         return 0;
>
> commit 347c2201ae065d608e9aee9bac2e93f9b9418156
> Author: koraynilay <koray.fra@gmail.com>
> Date:   Sun Nov 29 18:10:31 2026 +0100
>
>     ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
>
>     Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
>     xflags instead of FS_*_FL flags.
>
>     Signed-off-by: koraynilay <koray.fra@gmail.com>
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

opportunity: since already changing this line, define NTFS_RW_XFLAGS
in this patch and set
            u32 allowed =3D NTFS_RW_XFLAGS;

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

This open coded check looks a bit random.
Perhaps we could start with a simple variant of fileattr_has_fsx()
which takes a single mask, as we discussed before:

           if (fileattr_has_unsupported_xflags(fa, NTFS_RO_XFLAGS |
NTFS_RW_XFLAGS))
                   return -EOPNOTSUPP;

And later, in the next patch, it is changed to a helper that takes
two masks and verifies more based on the masks.

I don't have the exact recipe but that's the general idea.
Does it make sense?

Anyway, not insisting on anything w.r.t the two steps, just that
the end results checks the input fileattr are supported by the fs.

Thanks,
Amir.
