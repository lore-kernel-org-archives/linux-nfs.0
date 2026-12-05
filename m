Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506327;
	b=N3wnPZi/ZvQfHXTvLI/Oe5QJrVWVlg7JYXMYEbNdBaUrkKY5gU55UeGX4aLZNMezEHQk
	 tvpMVioET+mYQrkqhHfgPSnt2yWmlCk7D/5P1ptLby1RF7S/TicJHVIWNa0mlrc3rAeXM
	 4M4S0q1DC3sZKf5nAbPs6+0UGu9KnKbACx5sOIbawqhOWHWQNaVSNx1tp6+5gwT3ZpgHh
	 ZObXp2g6mnKbOmcwzxC5KSKATofR4wZHkTQSLbB1nlHKfI6idvjM/KKZPHqNhsOuUIXM5
	 U/sMEPOwwWF8aEUuDaogMrRY3xus1bBK0orCtYZyorJSAo9y+RXt+zWxdcdZ2iFPrFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
	b=gIlz4luRNmdgR6t5EZj98z2pjkfCEIgJdGm1piC0tqE4+m0qmBFDaMxbhb5wjjytCOiD
	 DiQ/dYc9KFddGQztLBhqI9SyQsyzftDfw4/0L9zWDNOViZx/HRi7FkwqQNIqlIpgfodP6
	 PL3W8wTK5NT7m3NB/5A+uNGDcJKejoc4fgSgVuShMsJ5wg8PhZTpkoDa0y0VgE4po3kbp
	 J6ukU+n6kQH9qVkWtlwVks17zlYCeDKS+pNomWF+3cxMPl4eWN5XT1B/kR6Hp88txfRlY
	 O78Z6zVCoXNYjqiiVKIoFfaOmlN+ll7/92neVceoaTTZ9Gvj/nk0QVSWqya9z1piARA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDlL3JVY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8645B606A33A
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 21:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8645B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDlL3JVY
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso2634000a12.3
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 13:32:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506325; cv=none;
        d=google.com; s=arc-20260327;
        b=R+Byco6Mlfdt41ix3YP4Z7ZuuNK+fSlvKdh4r5XL9YJ2zlJBnHG8O5BSC8fKeA5pX8
         nkazls3/x/tjQOieGnaH29LWrQDR1bREwGTEicWqGYGkRjMVsJgi3KHU66X+CMFiJZZu
         V2pUnbnFCTAm1R44ijALE7+IEKaLaHOSwscc226UCK6o550DXTTrmaZf4+uKZOkxTOag
         vscIepuXeg0p1wrzsOgtAdCMeCxgIdEJjdfJXPIUIiDdE+kq8PZ7smBsTAPc7xQgVZug
         5/8KIWVbqMANvf/JPi+yYlRuqp8dpxsgcLscGJcamVD6iB2lRMBXdcfz/McFJX2QJF6n
         Qi9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        fh=Km9RDjjy/GJ7thDpbbkXGXnGWNTT8d9fjsGuEYXMPS4=;
        b=SW8+Jx8JoMcXKt1vzHwcD/9bchalJ7ZHHufWXwOEPMgInGYm1sX7tPioVfSP7QgmZo
         2xKpvzF/wsLszmqMq7KeED+u9jJvCL3ojAI04TLbwLUlugNUdFtXfdNHEnfyfFlmEfJb
         DBjkt6HgEx5RIOWvsJqHATJsyMv7GVmQHtQAtLHonmfoIyCXU5ppNuCfvxQJcTvacJHj
         /dbzAaZ8vukiTBNe8EnlAQz3KXMcRCttqvlW+XSlAF+kUKv07MrbsITibAF7XSwoD17a
         uOPsdHpo3rdgs8rzWrWNQfOx3s5UHYkzu4w5tX1OD8rk3vP9hvkaQ+X+i3jx08A8OYqP
         t+3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506325; x=1797111125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        b=WDlL3JVYJP9yprNV8Jw9wXCrf4BxJYj704XyPbk1ov8cDPkL50qPXW39b6JSTeUXxN
         ukjqrRDOa4RLxEfViE1Di8aE+BwJVsrHNP2Ar5E8u7PoaJ59pfc3jB8VQaCtiLCD/qpz
         nsn3QV8G1/kVopTTsNhrP+G0mTwEydfGQTtwatZ4NnpiBZhl1OIuoNtjOGLtp6JP5KON
         qCD+eA7pLcI5rCfN4Y3Qq2wlRSDxFi3TLtVEPBTbznCzd4tXRuj1/XeXaW4sX2WQH+hV
         ImVCHreC2EeWjNKdKi1Bz77Cc7FnlO2PKcCGacyHviDLvXn+Q9+Oa+FbZdm1f7BjbJUn
         fz8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506325; x=1797111125;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        b=bZV+ehDzGFcnMFT4cwL4AKnuybvi4kxenFzHRVIonYh4mUnASZ6/sTJCjWD9MzlfqN
         zs/v4y3+mIL5S4YeYYr7oTRLUXor35fHcEwp2NuTy3+h/sZpXizhqh09NP0d3Ou+mJ8+
         8hdrJybXLSmzC7udFH6HKxhyxF3pA00v702MJ0EafgS3/4O7y58xcqdEDp+U+fi4m3vV
         Am4FGkbxn3qtUww9avK7mIVM1PuOoHXdqjSKAQDiDGq3YZQEqxSBym9l44JYuvNF819y
         oyAFVev1YWWqfa+OzIwJjMnuOeiC1Q66uC24epjTE67ADTPFmT/wXrJWljoPdkkMVzt1
         XA2Q==
X-Forwarded-Encrypted: i=1; AL+hErGvnCcfXArLl7bzoft/DnXlPceCMBRgnrFQ/DXPgo55I7BoJgqxYSUJoyzoaNKQvntBaTSSFlJuZzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDzwjhNE/qKpv4LYQ5rW/x0Qyd3Ui3ACwQRvRbMx4ntUjEsybn
	yIGJA9nUVywB8aIDWyIDFin5I0K9n3oPt7Vwm0pmBAxDpJe5hey076RIpRiGdKpu5jzmtrg6rlh
	2fs5WoKcueqLsA+REU0gGEU4N/8S1AdQ=
X-Gm-Gg: AZFdTZeUK+pnXdAxV+uYsHB7l6KCwrV0o75F2xAemjl7WyDeZvpX4jTgVL64Q8JRNUL
	3lcts578Hn414zhN8OxImkGZiTQmfDWRS9pW76tHk/iP0ox3bJKf47g9o8dXl7pbEcwHI02z/sx
	KYunmuo+SdCJBWoRwyH5Vdt28/Scvy/bPtRK4hTme05u1bjvpXhE3XqFreSobBWOTbyRs7rER0e
	JM5j7UQ7TV0mjxSCgH6P5CcR/lDEAVXd8dqhttDDbh7XnoawVedRFP7je1CBU2lRowhWImNOGRw
	KPvMcMqgO2/hwj4FvlmEAMSAPgCGl2OHmXO/adTGPJnAIgr6Yy7ohSFpcp5JPpLoJ9un2kkd8CQ
	CCoDuQoeDUwr+HYieagoyEXDP/XO90oBESPjx+e95W5dMWb12Ph6D15151o6AbgoF4P1tR/lbYK
	t52/+ZL+jdctapqQc=
X-Received: by 2002:a05:6402:2488:b0:6b6:4dcd:967e with SMTP id
 4fb4d7f45d1cf-6bcc192c281mr3552454a12.20.1796506324754; Sat, 05 Dec 2026
 13:32:04 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-11-koray.fra@gmail.com>
 <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
In-Reply-To: <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:31:53 +0100
X-Gm-Features: Aa3M54qoJJRt8T2vGYbfmUUqylYVqMGBprPCoYYP0NjcnnSlXQfCr_PxbMVb834
Message-ID: <CAOQ4uxizqz_7VeveQ84=GFEKsP8uR_3wY+udA7L4fu1n_p6z8w@mail.gmail.com>
Subject: Re: [PATCH v5 10/12] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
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

On Sat, Dec 5, 2026 at 9:25=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> > xflags instead of FS_*_FL flags.
> >
> > Add macros for NTFS specific RW and RO xflags.
> >
> > Add fileattr_fsx_ok() helper to let filesystems that support xflags
> > check for unsupported xflags and value fields being passed.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
>
> This is nice :)
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>
> > ---
> >
> > The robot suggested the _ok suffix and it works very well IMO.
> >
> >
> >  fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
> >  include/linux/fileattr.h | 30 +++++++++++++++++++++++++
> >  2 files changed, 56 insertions(+), 22 deletions(-)
> >
> > diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> > index 7882e256133e..68e66e7912ca 100644
> > --- a/fs/ntfs/file.c
> > +++ b/fs/ntfs/file.c
> > @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct fil=
e *filp)
> >         return 0;
> >  }
> >
> > +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> > +                       FS_XFLAG_CASEFOLD)
> > +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> > +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> > +
> >  /*
> >   * ntfs_fileattr_get - inode_operations::fileattr_get
> >   * @dentry: dentry to report the flags of
> > @@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, stru=
ct file_kattr *fa)
> >  {
> >         struct inode *vi =3D d_inode(dentry);
> >         struct ntfs_inode *ni =3D NTFS_I(vi);
> > -       u32 flags =3D 0;
> > +       u32 xflags =3D 0;
> >
> >         if (NVolShutdown(ni->vol))
> >                 return -EIO;
> >
> >         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> > -               flags |=3D FS_COMPR_FL;
> > +               xflags |=3D FS_XFLAG_COMPR;
> >         if (NInoEncrypted(ni))
> > -               flags |=3D FS_ENCRYPT_FL;
> > +               xflags |=3D FS_XFLAG_ENCRYPT;
> >         if (vi->i_flags & S_IMMUTABLE)
> > -               flags |=3D FS_IMMUTABLE_FL;
> > +               xflags |=3D FS_XFLAG_IMMUTABLE;
> >         if (vi->i_flags & S_APPEND)
> > -               flags |=3D FS_APPEND_FL;
> > +               xflags |=3D FS_XFLAG_APPEND;
> >         if (vi->i_flags & S_NOATIME)
> > -               flags |=3D FS_NOATIME_FL;
> > +               xflags |=3D FS_XFLAG_NOATIME;
> >         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> > -               flags |=3D FS_NODUMP_FL;
> > +               xflags |=3D FS_XFLAG_NODUMP;
> >         if (!NVolCaseSensitive(ni->vol))
> > -               flags |=3D FS_CASEFOLD_FL;
> > +               xflags |=3D FS_XFLAG_CASEFOLD;
> >
> > -       fileattr_fill_flags(fa, flags);
> > +       fileattr_fill_xflags(fa, xflags);
> >         return 0;
> >  }
> >
> > @@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
> >  {
> >         struct inode *vi =3D d_inode(dentry);
> >         struct ntfs_inode *ni =3D NTFS_I(vi);
> > -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> > -                     FS_NOATIME_FL;
> > +       u32 allowed =3D NTFS_RW_XFLAGS;
> >         u32 readonly =3D 0;
> >         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >         unsigned int new_fl =3D 0;
> > @@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idm=
ap, struct dentry *dentry,
> >         if (err)
> >                 return err;
> >
> > -       if (fileattr_has_fsx(fa))
> > +       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
> >                 return -EOPNOTSUPP;
> >
> >         /* chattr passes the unchanged read-only flags back to us too. =
*/
> >         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> > -               readonly |=3D FS_COMPR_FL;
> > +               readonly |=3D FS_XFLAG_COMPR;
> >         if (NInoEncrypted(ni))
> > -               readonly |=3D FS_ENCRYPT_FL;
> > +               readonly |=3D FS_XFLAG_ENCRYPT;
> >         if (fa->flags_valid &&
> > -           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
> > +           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT)))
> >                 return -EOPNOTSUPP;
> >         allowed |=3D readonly;
> >
> >         /* Case folding is a read-only, mount-wide property. */
> >         if (!NVolCaseSensitive(ni->vol))
> > -               allowed |=3D FS_CASEFOLD_FL;
> > -       if (fa->flags & ~allowed)
> > +               allowed |=3D FS_XFLAG_CASEFOLD;
> > +       if (fa->fsx_xflags & ~allowed)
> >                 return -EOPNOTSUPP;
> >
> >         forced_immutable =3D ntfs_is_forced_immutable(vi);
> > -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> > +       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
> >                 return -EPERM;
> >
> > -       if (fa->flags & FS_IMMUTABLE_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> >                 new_fl |=3D S_IMMUTABLE;
> >                 /* Do not persist an immutable bit derived from the mou=
nt. */
> >                 if (!forced_immutable ||
> >                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> >                         linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> >         }
> > -       if (fa->flags & FS_APPEND_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_APPEND) {
> >                 new_fl |=3D S_APPEND;
> >                 linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> >         }
> > -       if (fa->flags & FS_NODUMP_FL)
> > +       if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> >                 linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> > -       if (fa->flags & FS_NOATIME_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> >                 new_fl |=3D S_NOATIME;
> >                 linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> >         }
> > diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> > index 4779aaf81b9f..d62b1cafea84 100644
> > --- a/include/linux/fileattr.h
> > +++ b/include/linux/fileattr.h
> > @@ -99,6 +99,36 @@ int copy_fsxattr_to_user(const struct file_kattr *fa=
, struct fsxattr __user *ufa
> >  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
> >  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
> >
> > +/**
> > + * fileattr_fsx_ok - check if fileattr flags and values are supported
> > + * @fa:                pointer to the input request
> > + * @supported: bitmask of supported FS_XFLAG_* xflags
> > + *
> > + * Used in ->fileattr_set() by filesystems that support setting xflags=
 but do
> > + * not support masks.
> > + *
> > + * Return: false if @fa contains xflags not present in @supported or i=
f any
> > + * value field is non-zero while its xflag is not in @supported, true
> > + * otherwise.
> > + */
> > +static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
> > +                                  const u32 supported)
> > +{
> > +       if (fa->fsx_xflags & ~supported)
> > +               return false;
> > +
> > +       if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
> > +               return false;
> > +
> > +       if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
> > +               return false;
> > +
> > +       if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
> > +               return false;
> > +
> > +       return true;
> > +}
> > +
> >  /**
> >   * fileattr_has_fsx - check for extended flags/attributes
> >   * @fa:                fileattr pointer
> > --

One more small improvement:
Please use fileattr_fsx_ok() for fileattr_has_fsx() to get rid of it's
awkwardness:

and also add that same "used by whom" part to its Kernel doc:

* Used in ->fileattr_set() by filesystems that do not support setting xflag=
s
* which are not converted by vfs to FS_*_FL flags.

static inline bool fileattr_has_fsx(const struct file_kattr *fa)
{
        return fa->fsx_valid && !fileattr_fsx_ok(fa, FSX_COMMON);
}

Thanks,
Amir.
