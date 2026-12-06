Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564869;
	b=DPqN+8pJ+Ocp8r/4TgDvbQMAlluvmVE4Xkqt9GKKugBQFLrNvUJY+5hciNISE9Lg5Cmr
	 ElarOzp0rv6G3hTaik8JjbWYj6GDei2xZYoQPUpmDDJxk1ONIXN6LIP2RuOosJkCfgSF3
	 U9IBqt+ANzIOCcmt5FkE6mHlYdolfRg9Uio1WYlQufXg6SopjoRYgcjXCOy/k6/N/WWdB
	 dYHyEGXSnm11WMKOmT7CrkBZEmV2XRAY/W13GFTZUoAUEDFlr7AIrzJW/Mry4+XcI5w38
	 5wDqK0ip+CKKJRB0SaGlOruUGQi/CoUnwxb0seB8OTHm3lnt4rivNbjgeqODqbVv41A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=24/KA4bdXVHfKCXyEjcOC1PnVfGGfXLKfVQ/UDox9o8=;
	b=tsGZVA6jMcsQR2lxijPfG+8rMmNs0UMf91qs0NlO21F0r8Os7Q978Lard83v3XR1tlsS
	 AmYlurJ5mF9JGJh8B7tTZtPio5rNie6+t5YqppHE0SVJFxGfFl6bdp28FPEzen5iQRDGF
	 XkToAceKnOSWw2Xx3hDCniU8cl7dC4HkRzFwGF2dlleIgwzJ2ASMHd/wva4mn5681fxOk
	 5APntiCbC8QbZKLFnCR36v7ZMJoiKbnJGpNJYntRicYU+v+0Pr0VQ4OuwkYucVWJWOzCP
	 EYtE2x6/eUPYnDzZpgNs0cXWkEU+ktOcdyTdPFYX7r401Iu0A7+VPf0L5c7S0jeuuvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpYNrklW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA3F606A324
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 13:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA3F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PpYNrklW
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so5600213a12.1
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 05:47:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564867; cv=none;
        d=google.com; s=arc-20260327;
        b=HxvmWEE4lLqB4pNLYr331OX+1rSYmQa1dR6GU5fABgPIcagWUaiZhe1esy86rUO2yJ
         4Q0YvSgOQj7TRHGo0dNw+/akiQjH+2V8H3wSOOcDyx0ATLu8GkhrgZVn7Q7SiceFJmfu
         sbYscHTlTKPH72BWNDtN0cpg3FhSwPfsMfGmNHCA78SR8yY44/e5vUXLelFPQmXQtpxe
         Z6CQ77X0+bIdYMJkaAGHSYiHB+pmVNDrHS2EqJM31hiVO/riuUin8NT/K+hjhMY7yNJS
         TkMy3eTuUMhano9QRHpx+r+J46gr6zKuRTnHOuSooAcUmzsiXhA2LQg69FLLxtLalB8O
         dotg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=24/KA4bdXVHfKCXyEjcOC1PnVfGGfXLKfVQ/UDox9o8=;
        fh=E1aEuVAefXDdS90tdAgCAvuz+PFxGzNpSPLBrX2ycTA=;
        b=aJDLrteKigWEFGDBPNRnlJQYLQ9GGJsDHUgG7sHJcWkZlLn9M1LzopZRXxtPekvhE2
         /82Iu0UmGqZA3+xOwKGSIuT1TcYdu5fRBXmb3MmsPWyji0JjHfwPTU6D+ZzcpHQBIpLL
         jG37GQJap9tGmDKj1TGiSz8OTL7mVo+e/2LJuQmVy2w49Loqp+Li1NnP7CtsEw82gAIe
         uJwmMxebkJ1E7uVTDUNYqjg9BvjiqovGgvA6JHP7BQQoROlwdBNi1IHDMO+fPpzc95OJ
         5g4hw+nb5fKmENNQmzsUQfKhUn+23y0KpTJ/H+u0w1B2VzxJK/X6a7bofb3gwkdUba9h
         CjSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564867; x=1797169667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=24/KA4bdXVHfKCXyEjcOC1PnVfGGfXLKfVQ/UDox9o8=;
        b=PpYNrklWQypj36084/clcjh/XmqR75Lz7F8gAsoawQQWrN1hs56r09ebd5q82U7G/+
         vN8mGCrdnEu4r/36e8o3YkJkQHTd5cpNkQw4Tvz8TF7Cbp6KDO+uswCwlHtD5qaomHPD
         Dz+9ajbl1t7yujMTdOskxFZtNsPVR8I/qlefMrU8EvYc5MsAy9UC2CuR0aw8yXxUqgA3
         77kCuaNB6wiWZ/Fxx3cYflppC08B3hiM+FV1jbaSYNJa9V1G9clfuuubIRwFE++XJY72
         4RBmMYE5r39JMReniGD6up8naiqRewvGivV51S5uRaoWaG6+l3wKeLEW9fl9MNPtwSQy
         tBcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564867; x=1797169667;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=24/KA4bdXVHfKCXyEjcOC1PnVfGGfXLKfVQ/UDox9o8=;
        b=cS6N2LMdjbxMD9jz5ej5ikdNNk/Na46trY6k1owcG+kjdFtINsQkteQnHPW7Fj53Hi
         0NIlQ1xpt+SZnl4gk5ExfOE+mYD4zg0kp6fyogjD9rb5Hbnr1P+QH+A0+PUqQJVgaIbt
         Buav/FAQvJMvuK/UtLekeF1CUrdzXMzO2uPQWfz+eUe9yd6HB90JfQ1kN5rFONMpPE88
         onFb55+JieQN1XQ1XTRuBiHPUHQdQj6WJLpLqy1uoaVqmaYyDtxH2XzzeHPafPQV0Z/8
         wqn5y3TdMHg1iqpbZvuKy3mDs4a41FI5126Drd7bsv+DI/kjJGqAbl69QB6GfUXD6Mdd
         iF4g==
X-Forwarded-Encrypted: i=1; AL+hErF3zEnl9V+jRrQk27Z0COZDcUWlK0iCTE/bEBDy2YlmDmFy4Tp7oqKMLxsRKSjyVMJr6sGZJ2sIZno=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIVIifFv3cnYRePyAsOskMV8f64mRYYSAe6DkxPx1UglplzpqJ
	5zZ+rjr4bY6hsvhCHBVL/ZtSu9RYyrNTdNVlh8VT9RiTsv9RxQD1gv6NUJU8nQr04PHAg7HkyzB
	4J66oHKSeCa36zrFQ8YNJM2J/HfgY2iQ=
X-Gm-Gg: AZFdTZfASK7uILwCns43xybIOZwXZuq0jCLP3ckSYS8/tt9s+2wRyxvRk1nlUUhWkj6
	C1bETTlfe+ICBPMNlirjA1yX6bTQp4feitX95podSBtyxqKhRXIWQOyHW2rcEqJgxanSSTQfq1O
	mcQkPg9f9FHralS1g+BWW7eo93Ikf0rMm0uzfHIwZDj/wEuPRbnpGubQ4JQ+kfDx2qjQeRvmsjD
	r/jfDEu1ZMRO5xP9u8OOKDlimzC6VkLd3i2IVtdEeEUtTLQ40Pjk0pbjBNw0sUdCcP21WUtaLcX
	+omQgFr4xNuswVfGhqgeudUL2RasFHZqxbNR3Qj7TEYevwmMdFLyk46kxXSAna4WSPM31cJjCRL
	iny0TIp2g7V1mkADQRKYm1PW9739WWFCHaiWf79n0xUAehr/P4IwoYuEam4D5Xe2hvu4jfQ==
X-Received: by 2002:a05:6402:1941:b0:6bb:1f5f:fe2b with SMTP id
 4fb4d7f45d1cf-6bc997f11e0mr6431346a12.2.1796564866562; Sun, 06 Dec 2026
 05:47:46 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com>
In-Reply-To: <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:47:35 +0100
X-Gm-Features: Aa3M54qIyOXuN_ihrXq2npz8uL2KQIXn2tgZntPm1pYW_VbjxR7bwsBjl1cdAYE
Message-ID: <CAOQ4uxhpLofwstxrA=beHnjVtMDfcpG=txHKSTUO+6jfBk0zCQ@mail.gmail.com>
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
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

On Sun, Dec 6, 2026 at 2:22=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
>
> fs: add initial implementation of xflags masks to fileattr API
>
> "initial implementation" is too vague, this patch implements
> the vfs parts of the fileattr mask api so just say so
>
> > Add read-write and read-only masks to the fileattr API to let
>
> to the vfs fileattr API, to avoid ambiguity
>
> > filesystems advertise their support for specific xflags, like
> > statx.stx_attributes_mask, and to let userspace specify only which
> > xflags it wants to change without needing a RMW cycle.
> >
> > The masks have the following semantics:
> > - read-write mask:
> >   * for filesystems: advertise which xflags they support changing
> >   * for userspace:   specify which xflags it wants to modify
> > - read-only mask:
> >   * for filesystems: advertise which xflags they support only reading
> >   * for userspace:   ignored
> >
> > And they should be filled according to the following:
> > - GET:
> >   each filesystem that wants to implement this new API fills the masks
> >   according to its supported read-write and read-only xflags,
> >   then:
> >   * for boolean xflags: it fills fsx_xflags with the current on-disk va=
lue;
> >   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
> >     xflag value in the struct field;
> > - SET:
> >   userspace fills the rw_mask with the bits of the xflags it wants to
> >   change, then:
> >   * for boolean xflags: it provides the xflag value as a bit in fsx_xfl=
ags;
> >   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and then
> >     provides the value in the struct field; if the xflag bit is set to =
0
> >     instead and the value is 0, this informs the kernel to unset/clear
> >     that value (if the value field is non-zero it should get rejected
> >     with -EINVAL).
> >
> > To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_masks
> > selectors to struct file_kattr, so we can know when a user of this API
> > (userspace or filesystem) supports them.
> >
> > To eventually make both non-masks and masks programs interact correctly
> > with both non-masks and masks filesystems, add:
> > - fileattr_set_{from,to}_masks(): convert between non-masks
> >   read-modify-write API and masks API;
> > - fileattr_set_convert(): handles calling the above helpers as needed,
> >   then calls fileattr_set_preserve() if neither userspace nor filesyste=
m
> >   has masks.
> >
> > Note that this is only the initial internal VFS implementation: it
>
> Drop "initial"
>
> > doesn't include any changes to UAPI yet, nor does it include
> > FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> > project ID using masks.
>
> odd remark - user cannot set anything with masks yet.
>
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >  fs/file_attr.c           | 197 +++++++++++++++++++++++++++++++++++++--
> >  include/linux/fileattr.h |   6 ++
> >  2 files changed, 197 insertions(+), 6 deletions(-)
> >
> > diff --git a/fs/file_attr.c b/fs/file_attr.c
> > index c1a0272f1a83..2cc06b5117f8 100644
> > --- a/fs/file_attr.c
> > +++ b/fs/file_attr.c
> > @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 =
flags)
> >  }
> >  EXPORT_SYMBOL(fileattr_fill_flags);
> >
> > +static u32 flags_to_xflags(u32 flags)
> > +{
> > +       struct file_kattr tmp =3D {};
> > +
> > +       fileattr_fill_flags(&tmp, flags);
> > +       return tmp.fsx_xflags;
> > +}
> > +
> >  static u32 xflags_to_flags(u32 xflags)
> >  {
> >         struct file_kattr tmp =3D {};
> > @@ -103,7 +111,17 @@ int vfs_fileattr_get(struct dentry *dentry, struct=
 file_kattr *fa)
> >         if (error)
> >                 return error;
> >
> > -       return inode->i_op->fileattr_get(dentry, fa);
> > +       error =3D inode->i_op->fileattr_get(dentry, fa);
> > +       if (error)
> > +               return error;
> > +
> > +       if (fa->has_masks) {
> > +               fa->fsx_xflags_rw_mask &=3D FSX_FSXATTR_MASK;
> > +               fa->fsx_xflags_ro_mask &=3D FSX_FSXATTR_MASK;
> > +       }
> > +       fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
> > +
> > +       return 0;
> >  }
> >  EXPORT_SYMBOL(vfs_fileattr_get);
> >
> > @@ -189,16 +207,165 @@ static void fileattr_set_preserve(struct file_ka=
ttr *fa,
> >         if (fa->flags_valid) {
> >                 /* FS_IOC_SETFLAGS */
> >                 fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> > +               fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
> >                 fa->fsx_extsize =3D old_ma->fsx_extsize;
> >                 fa->fsx_nextents =3D old_ma->fsx_nextents;
> >                 fa->fsx_projid =3D old_ma->fsx_projid;
> >                 fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> >         } else {
> > -               /* FS_IOC_FSSETXATTR or file_setattr */
> > +               /* FS_IOC_FSSETXATTR or file_setattr without masks */
> >                 fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> >         }
> >  }
> >
> > +/*
> > + * Convert FSSETXATTR input format without masks, coming from userspac=
e, to
> > + * input format with masks, for filesystems that already support masks=
.
> > + */
> > +static int fileattr_set_to_masks(struct file_kattr *fa,
> > +                                const struct file_kattr *old_ma)
> > +{
> > +       u32 changed =3D 0;
> > +       u32 new_rw_mask =3D 0;
> > +       u32 new_xflags =3D 0;
> > +
> > +       if (fa->flags_valid) {
> > +               /*
> > +                * Assume that if the filesystem supports masks it supp=
orts its
> > +                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags=
_rw_mask.
> > +                */
> > +               changed =3D fa->flags ^ old_ma->flags;
> > +               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_ma=
sk))
> > +                       return -EOPNOTSUPP;
> > +
> > +               changed =3D flags_to_xflags(changed);
> > +       } else { /* if (fa->fsx_valid) */
> > +               changed =3D fa->fsx_xflags ^ old_ma->fsx_xflags;
> > +               changed &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
> > +       }
> > +
> > +       new_xflags =3D fa->fsx_xflags;
> > +
> > +       new_rw_mask =3D changed;
> > +
> > +       if (fa->fsx_valid) {
> > +               if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
> > +                       new_rw_mask |=3D new_xflags & FSX_EXTSIZE_MASK;
> > +
> > +               if (fa->fsx_projid !=3D old_ma->fsx_projid)
> > +                       return -EOPNOTSUPP;
> > +
> > +               if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
> > +                   fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
> > +                       new_rw_mask |=3D FS_XFLAG_COWEXTSIZE;
> > +       }
> > +
> > +       /* Make sure we're only setting the wanted bits. */
> > +       new_xflags &=3D new_rw_mask;
> > +
> > +       /* Mask aware filesystems shouldn't use fa->flags, but just to =
be sure. */
> > +       fa->flags =3D xflags_to_flags(new_xflags);
> > +
> > +       fa->fsx_xflags =3D new_xflags;
> > +       fa->fsx_xflags_rw_mask =3D new_rw_mask;
> > +       fa->has_masks =3D true;
> > +       fa->use_masks =3D true;
> > +
> > +       fa->fsx_valid =3D true;
> > +       fa->flags_valid =3D false;
> > +
> > +       return 0;
> > +}
> > +
> > +/*
> > + * Convert input format with masks, coming from userspace, to FSSETXAT=
TR input
> > + * format without masks, for filesystems that don't support masks yet.
> > + */
> > +static int fileattr_set_from_masks(struct file_kattr *fa,
> > +                                  const struct file_kattr *old_ma)
> > +{
> > +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> > +       u32 new_xflags =3D fa->fsx_xflags;
> > +       u32 new_flags =3D 0;
> > +
> > +       if (rw_user_mask & ~(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK))
> > +               return -EOPNOTSUPP;
>
> FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK is open coded 3 times in this patch.
> Please define FSX_FSXATTR_SET_MASK here and add FS_XFLAG_PROJID to it
> in the PROJID patch.
>
> > +
> > +       /* Do RMW. */
> > +       new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
> > +
> > +       /* RMW filesystems only expect writable fsxattr xflags. */
> > +       new_xflags &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
> > +
> > +       new_flags =3D xflags_to_flags(new_xflags);
> > +       new_flags |=3D old_ma->flags & ~FS_COMMON_FL;
> > +
> > +       /* User didn't turn on any flag for extsize. */
> > +       if (!(fa->fsx_xflags & FSX_EXTSIZE_MASK)) {
> > +               if ((rw_user_mask & FSX_EXTSIZE_MASK) &&
> > +                   !(new_xflags & FSX_EXTSIZE_MASK)) {
> > +                       /*
> > +                        * If the user wants to clear one of them and n=
either
> > +                        * is set after the RMW above, clear fsx_extsiz=
e.
> > +                        */
> > +                       fa->fsx_extsize =3D 0;
> > +               } else {
> > +                       /*
> > +                        * If the user doesn't want to clear either of =
them OR
> > +                        * the other flag is still set after RMW, prese=
rve the
> > +                        * old value.
> > +                        */
> > +                       fa->fsx_extsize =3D old_ma->fsx_extsize;
> > +               }
> > +       }
> > +
> > +       fa->fsx_projid =3D old_ma->fsx_projid;
> > +
> > +       if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
> > +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> > +       else if (!(new_xflags & FS_XFLAG_COWEXTSIZE))
> > +               fa->fsx_cowextsize =3D 0;
> > +
> > +       fa->flags =3D new_flags;
> > +       fa->fsx_xflags =3D new_xflags;
> > +       fa->fsx_xflags_rw_mask =3D 0;
> > +       fa->has_masks =3D false;
> > +       fa->use_masks =3D false;
> > +
> > +       fa->fsx_valid =3D true;
> > +       fa->flags_valid =3D false;
> > +
> > +       return 0;
> > +}
> > +
> > +/*
> > + * Handle converting between FSSETXATTR and masks formats based on use=
rspace and
> > + * filesystem support.
> > + * Preserve unchanged bits from old_ma.
> > + */
> > +static int fileattr_set_convert(struct file_kattr *fa,
> > +                               const struct file_kattr *old_ma)
> > +{
> > +       bool fs_has_masks =3D old_ma->has_masks;
> > +
> > +       if (fa->has_masks) {
> > +               if (!fs_has_masks)
> > +                       return fileattr_set_from_masks(fa, old_ma);
> > +
> > +               /* Both have masks, pass the request through. */
> > +               return 0;
> > +       }
> > +
> > +       if (fs_has_masks)
> > +               return fileattr_set_to_masks(fa, old_ma);
> > +
>
> Suggest symmetric and nicer on the eyes:
>
>        /* Pass a masked request as is to a filesystem that supports masks=
 */
>        if (fa->has_masks && fs_has_masks)
>                return 0;
>
>        if (fa->has_masks)
>               return fileattr_set_from_masks(fa, old_ma);
>
>        if (fs_has_masks)
>               return fileattr_set_to_masks(fa, old_ma);
>
> > +       fa->fsx_xflags_rw_mask =3D 0;
> > +
> > +       /* Initialize missing bits from old_ma. */
> > +       fileattr_set_preserve(fa, old_ma);
> > +       return 0;
> > +}
> > +
>
> Otherwise the patch looks very nice and clean
> and is the correct logic step for review.

And with those comments fixed, feel free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
