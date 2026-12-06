Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796563348;
	b=xqLQQwaQG4qwqGqdeG5VgAsasBE56UJbkIj2n5xtSH1wyaAtM/zbkvpQgOxJ3hXCnnl5
	 Lf0cBdYgnvKzN2Y07i/gs9IIRjUgaiD7HkANch4AIqriwrANufl5bbIdVccJDNrmIBjQr
	 daWi/Tux5V3IIhcLW8tnOZTFamMESylaJC/TckyrpOCeUXjFL9ayMgInYNSO+IK/8yeu/
	 BQXmv3hYU81D6/BZk6Rf8t3t9Gi5DQuZ7J3DrotA6EnKtvnrajyzPAvFfSeBbDZIy4Q+3
	 qOxSCKKBSUdU6QuK5J7sUSEc9OaiwBfmyD9NtXV5OZfjBWbC8pJvPloA7kgk9PNo3yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2GxKyt+3fHMBKGzlPICUMsOyJZ8pZV/M3+bIov3z638=;
	b=Kn9C2ipeuuzE1NjVjzgfXZXt4wgQRTMRjOHZkvUr0CZobMpYkNLoCwlWKE057H3ff2jN
	 0LWskhhPBbRLnnsy/wpoPyA9v+1IRbBs1vVQtQ2+241ivusOSmpqeV2INDAzyWZBR82pi
	 9JAQuOoRixXVn6C0ZB439dMvmV+V5yc4/T37hFKGQGRIy/83I1BgEPUZyO5T8nFoRKrNM
	 yCCJQoVEQTH4otJ1LFIoIYFJ4laS8fcou2AideL175u1O5ouuJyVB/HzVFY3VuJ6UvLB/
	 noFgGQLLHGD+iWyaL232pyJrxnL2rLwRGRgQBa5gj72ckFC8SPTS08UrOlvEpQCF+Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlDjCQhL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A114606A321
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 13:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A114606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlDjCQhL
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso3003414a12.1
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 05:22:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796563346; cv=none;
        d=google.com; s=arc-20260327;
        b=T81YOrAi5AgWh7m7xx5Rkt7lFZlo6co1DIFCmUOhNYjxqfwkFxcVjH7opNwMPUhePS
         rqL7pEXjgH8tk9P2wbE6eAXTWo6KzL6hduU2MlBCuZVewTqD5GjMlGcCsLGXdfE5mWXP
         s0emjqVNrMM9WjRdpZr5CFhjTe4pywFA14YjqlxH7XUQHtvs7walA4bYfuJRQWiQabb4
         AhQRiEKDPh92wgSvmnIsR1OC5t+0r43HON8XnD/QueLH4dDywd/fY55HPO7hycZqZyca
         FRchE414h7ZuoTUArExa3CM27z4WdeNisrFbtJS5C7xxPwh674RO1cheoXRKdgGHPPUb
         RblA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2GxKyt+3fHMBKGzlPICUMsOyJZ8pZV/M3+bIov3z638=;
        fh=91Gd90yzhxXftyFgN9Upxwc423oLGjfLfGu139uR+Ok=;
        b=XHRK5I0MZuF0KEhjG19w6a2/BVa3X4n/Bn2DHrF3PGyGlmeP3lBBDiBQ9HonD6Mz9N
         Y5D4hSAB07hl0G6Tphj+aXuuQsNJKoFNZBAHD3fWGqwpWO5gChlEhWaIOzpj+HoQPKKC
         V9wxQXbzD+DCPlXh/qR8H3za/nLYLNsZZPKnCcp+wGyrwoDNAhUFfUakSEzrct9mCEvZ
         joZNIusXm39H0duMMU1Q5+v1p/ZE2YHqXu+ATleLtoAzaIujedOjzWDyFDjoNv+JM61V
         EsEB0K8GpDr01LRmv7Ms/zAKXJf9n4L+zb0WSWSoROPzQycF/GfwsQOBH9gmJnYZnBbD
         yLdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563346; x=1797168146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2GxKyt+3fHMBKGzlPICUMsOyJZ8pZV/M3+bIov3z638=;
        b=nlDjCQhLczoO+rC1V5KH0I9VsNIvgiCjoLKLwYEHFUwFfHOUFUYwtT7YjNGHdeNoZz
         HBnrszSypvrawMkP2v921mxGqK4V/i+TI3oy6t4F3h9X/LVWtEFF97uPNQJVAeTqzVCt
         0McqTJTfjrX/pathshpUIieL3sFREvJlnYl+fT7/CB0SmRqZRJFvUxT6QcRZkfK+BEx8
         t7ZaMS/9ymMRQl0a4TQxPk/MGa7VApL8YRdUfaSjUzYZl4bIz+zxEFYlkAoqWmpc0FQy
         nDa6q1kQ6NZhuRboI00NtMK/CHIl50rJAd88qZltmuQ0Oy++lcecJ0YNmysBhQupdCkr
         wt/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563346; x=1797168146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GxKyt+3fHMBKGzlPICUMsOyJZ8pZV/M3+bIov3z638=;
        b=zHm2cmMl2sEfD/zc0+mwu+xoI/Z+KFA4r6AwO6oQ7LpkNH7rFat9haLZRwZF2gmAzf
         ldfej+nv8Avhw0+3iApPk83RcAVS+lWtyrDUPu4R200LIG9J8ig7jDmQLv1rZUXp2ee6
         xu7cPxmm90AAJTMkbvq9n1AFkJGJtuwlH7culxaeG37eiVgHE7AqjzjGj9IZFkA7njNh
         FPCZBPNFd68KBfQfKAnLaMINucujuBhHXvl1gKYXRSToa7EX0LXCw3GqkbBYHKxmFDFP
         2fncsimDeVJn3aaHaKhxy7/sklyhbgtqp5NvCbFzLt3mPr2o5IzXzUUbqCm60r+SsuBK
         vIvQ==
X-Forwarded-Encrypted: i=1; AL+hErEe4Yk/PwH0wn3wx5WXF9+pcxROAjdWqUudAQGmmcye6XSmRlI5E5Ktfek07izYqUdpS9f8j8P6g4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/BHO963odnorI1SZ+RkPKX68e9CGb7Ntjc0jab/Ua77Oj7F2O
	pezmuy1Kk5iUyuuuoi9Bn5kFPix989LtzyGw8/s0cnQJBL62kkZGb4mtMnpf/qXQpE55ngzskRH
	374cEYL/QOlVZz2+iBCOW2DVLdqCeqZo=
X-Gm-Gg: AZFdTZcuD7bJ7+bFgbY5Mb0VZ3THA57UFmr28B+W2rjWgH8wRPuU05yvGQ9JWHUvfUM
	jquGnIJKnSaLucsTsnUCmmAgUBjiam1CsFYXtxiXXe/FyYd1m060LmkqtKlEFGUJ1wT9jCEgwu7
	KnkErdr+C2fLBjQf/S0tW0LQo/Er2a1DHaUiCX+Lb6jV81+f2TEuvEFIRSTNPyJJNioBf6SuwkU
	sPP8GrqmB8/hPqBb7r6fP/aqdAjqckrhc0lWmNeqSMosdwHnR6gauUekWSmXz7u27jM/I1uiSeX
	EdNRXrXpZ8djJv15ZEQf2OfMVqQSrP+lDux+Rj5JirUk1/k0QEmd6Jo/Thpuy+4Y3jfa1JC2tFi
	9OyFKfIGuZ7ia4/hlDUjGFEaEyP5OJGcHGhRKtnQoepWTMGOaCbaCiZN6sAkzSedgXYwXGg==
X-Received: by 2002:a05:6402:5111:b0:6bc:4863:570f with SMTP id
 4fb4d7f45d1cf-6bcc1641c61mr5294154a12.11.1796563345881; Sun, 06 Dec 2026
 05:22:25 -0800 (PST)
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
In-Reply-To: <20261205142411.164484-6-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:22:13 +0100
X-Gm-Features: Aa3M54rDkc7zsnxz01cFVm77ZdrSh9XYCTgHtfd_vqUwP6fgEzEeNhAmaG0amk4
Message-ID: <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com>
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>

fs: add initial implementation of xflags masks to fileattr API

"initial implementation" is too vague, this patch implements
the vfs parts of the fileattr mask api so just say so

> Add read-write and read-only masks to the fileattr API to let

to the vfs fileattr API, to avoid ambiguity

> filesystems advertise their support for specific xflags, like
> statx.stx_attributes_mask, and to let userspace specify only which
> xflags it wants to change without needing a RMW cycle.
>
> The masks have the following semantics:
> - read-write mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace:   specify which xflags it wants to modify
> - read-only mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace:   ignored
>
> And they should be filled according to the following:
> - GET:
>   each filesystem that wants to implement this new API fills the masks
>   according to its supported read-write and read-only xflags,
>   then:
>   * for boolean xflags: it fills fsx_xflags with the current on-disk valu=
e;
>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
>     xflag value in the struct field;
> - SET:
>   userspace fills the rw_mask with the bits of the xflags it wants to
>   change, then:
>   * for boolean xflags: it provides the xflag value as a bit in fsx_xflag=
s;
>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and then
>     provides the value in the struct field; if the xflag bit is set to 0
>     instead and the value is 0, this informs the kernel to unset/clear
>     that value (if the value field is non-zero it should get rejected
>     with -EINVAL).
>
> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_masks
> selectors to struct file_kattr, so we can know when a user of this API
> (userspace or filesystem) supports them.
>
> To eventually make both non-masks and masks programs interact correctly
> with both non-masks and masks filesystems, add:
> - fileattr_set_{from,to}_masks(): convert between non-masks
>   read-modify-write API and masks API;
> - fileattr_set_convert(): handles calling the above helpers as needed,
>   then calls fileattr_set_preserve() if neither userspace nor filesystem
>   has masks.
>
> Note that this is only the initial internal VFS implementation: it

Drop "initial"

> doesn't include any changes to UAPI yet, nor does it include
> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> project ID using masks.

odd remark - user cannot set anything with masks yet.

>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 197 +++++++++++++++++++++++++++++++++++++--
>  include/linux/fileattr.h |   6 ++
>  2 files changed, 197 insertions(+), 6 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index c1a0272f1a83..2cc06b5117f8 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 flags_to_xflags(u32 flags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_flags(&tmp, flags);
> +       return tmp.fsx_xflags;
> +}
> +
>  static u32 xflags_to_flags(u32 xflags)
>  {
>         struct file_kattr tmp =3D {};
> @@ -103,7 +111,17 @@ int vfs_fileattr_get(struct dentry *dentry, struct f=
ile_kattr *fa)
>         if (error)
>                 return error;
>
> -       return inode->i_op->fileattr_get(dentry, fa);
> +       error =3D inode->i_op->fileattr_get(dentry, fa);
> +       if (error)
> +               return error;
> +
> +       if (fa->has_masks) {
> +               fa->fsx_xflags_rw_mask &=3D FSX_FSXATTR_MASK;
> +               fa->fsx_xflags_ro_mask &=3D FSX_FSXATTR_MASK;
> +       }
> +       fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
> +
> +       return 0;
>  }
>  EXPORT_SYMBOL(vfs_fileattr_get);
>
> @@ -189,16 +207,165 @@ static void fileattr_set_preserve(struct file_katt=
r *fa,
>         if (fa->flags_valid) {
>                 /* FS_IOC_SETFLAGS */
>                 fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> +               fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
>                 fa->fsx_extsize =3D old_ma->fsx_extsize;
>                 fa->fsx_nextents =3D old_ma->fsx_nextents;
>                 fa->fsx_projid =3D old_ma->fsx_projid;
>                 fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>         } else {
> -               /* FS_IOC_FSSETXATTR or file_setattr */
> +               /* FS_IOC_FSSETXATTR or file_setattr without masks */
>                 fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
>         }
>  }
>
> +/*
> + * Convert FSSETXATTR input format without masks, coming from userspace,=
 to
> + * input format with masks, for filesystems that already support masks.
> + */
> +static int fileattr_set_to_masks(struct file_kattr *fa,
> +                                const struct file_kattr *old_ma)
> +{
> +       u32 changed =3D 0;
> +       u32 new_rw_mask =3D 0;
> +       u32 new_xflags =3D 0;
> +
> +       if (fa->flags_valid) {
> +               /*
> +                * Assume that if the filesystem supports masks it suppor=
ts its
> +                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> +                */
> +               changed =3D fa->flags ^ old_ma->flags;
> +               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> +                       return -EOPNOTSUPP;
> +
> +               changed =3D flags_to_xflags(changed);
> +       } else { /* if (fa->fsx_valid) */
> +               changed =3D fa->fsx_xflags ^ old_ma->fsx_xflags;
> +               changed &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
> +       }
> +
> +       new_xflags =3D fa->fsx_xflags;
> +
> +       new_rw_mask =3D changed;
> +
> +       if (fa->fsx_valid) {
> +               if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
> +                       new_rw_mask |=3D new_xflags & FSX_EXTSIZE_MASK;
> +
> +               if (fa->fsx_projid !=3D old_ma->fsx_projid)
> +                       return -EOPNOTSUPP;
> +
> +               if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
> +                   fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
> +                       new_rw_mask |=3D FS_XFLAG_COWEXTSIZE;
> +       }
> +
> +       /* Make sure we're only setting the wanted bits. */
> +       new_xflags &=3D new_rw_mask;
> +
> +       /* Mask aware filesystems shouldn't use fa->flags, but just to be=
 sure. */
> +       fa->flags =3D xflags_to_flags(new_xflags);
> +
> +       fa->fsx_xflags =3D new_xflags;
> +       fa->fsx_xflags_rw_mask =3D new_rw_mask;
> +       fa->has_masks =3D true;
> +       fa->use_masks =3D true;
> +
> +       fa->fsx_valid =3D true;
> +       fa->flags_valid =3D false;
> +
> +       return 0;
> +}
> +
> +/*
> + * Convert input format with masks, coming from userspace, to FSSETXATTR=
 input
> + * format without masks, for filesystems that don't support masks yet.
> + */
> +static int fileattr_set_from_masks(struct file_kattr *fa,
> +                                  const struct file_kattr *old_ma)
> +{
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       u32 new_xflags =3D fa->fsx_xflags;
> +       u32 new_flags =3D 0;
> +
> +       if (rw_user_mask & ~(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK))
> +               return -EOPNOTSUPP;

FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK is open coded 3 times in this patch.
Please define FSX_FSXATTR_SET_MASK here and add FS_XFLAG_PROJID to it
in the PROJID patch.

> +
> +       /* Do RMW. */
> +       new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
> +
> +       /* RMW filesystems only expect writable fsxattr xflags. */
> +       new_xflags &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
> +
> +       new_flags =3D xflags_to_flags(new_xflags);
> +       new_flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +
> +       /* User didn't turn on any flag for extsize. */
> +       if (!(fa->fsx_xflags & FSX_EXTSIZE_MASK)) {
> +               if ((rw_user_mask & FSX_EXTSIZE_MASK) &&
> +                   !(new_xflags & FSX_EXTSIZE_MASK)) {
> +                       /*
> +                        * If the user wants to clear one of them and nei=
ther
> +                        * is set after the RMW above, clear fsx_extsize.
> +                        */
> +                       fa->fsx_extsize =3D 0;
> +               } else {
> +                       /*
> +                        * If the user doesn't want to clear either of th=
em OR
> +                        * the other flag is still set after RMW, preserv=
e the
> +                        * old value.
> +                        */
> +                       fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               }
> +       }
> +
> +       fa->fsx_projid =3D old_ma->fsx_projid;
> +
> +       if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       else if (!(new_xflags & FS_XFLAG_COWEXTSIZE))
> +               fa->fsx_cowextsize =3D 0;
> +
> +       fa->flags =3D new_flags;
> +       fa->fsx_xflags =3D new_xflags;
> +       fa->fsx_xflags_rw_mask =3D 0;
> +       fa->has_masks =3D false;
> +       fa->use_masks =3D false;
> +
> +       fa->fsx_valid =3D true;
> +       fa->flags_valid =3D false;
> +
> +       return 0;
> +}
> +
> +/*
> + * Handle converting between FSSETXATTR and masks formats based on users=
pace and
> + * filesystem support.
> + * Preserve unchanged bits from old_ma.
> + */
> +static int fileattr_set_convert(struct file_kattr *fa,
> +                               const struct file_kattr *old_ma)
> +{
> +       bool fs_has_masks =3D old_ma->has_masks;
> +
> +       if (fa->has_masks) {
> +               if (!fs_has_masks)
> +                       return fileattr_set_from_masks(fa, old_ma);
> +
> +               /* Both have masks, pass the request through. */
> +               return 0;
> +       }
> +
> +       if (fs_has_masks)
> +               return fileattr_set_to_masks(fa, old_ma);
> +

Suggest symmetric and nicer on the eyes:

       /* Pass a masked request as is to a filesystem that supports masks *=
/
       if (fa->has_masks && fs_has_masks)
               return 0;

       if (fa->has_masks)
              return fileattr_set_from_masks(fa, old_ma);

       if (fs_has_masks)
              return fileattr_set_to_masks(fa, old_ma);

> +       fa->fsx_xflags_rw_mask =3D 0;
> +
> +       /* Initialize missing bits from old_ma. */
> +       fileattr_set_preserve(fa, old_ma);
> +       return 0;
> +}
> +

Otherwise the patch looks very nice and clean
and is the correct logic step for review.

Thanks,
Amir.
