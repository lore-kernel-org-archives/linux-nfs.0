Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564434;
	b=wQQnKNCl1TjOBvjBmFwpnYxgRH6JzceDB/We6/MiJqINmBQtJsG01rb64G/RfmUQqpch
	 SOm+yS5DVcZVWBTwQByZlYUABPM572Kfm/tS+fDaNzh4Pu1ktoCAiDC+l+msfVEKMS1RN
	 4+uqq6J5XsDmqx8Krn20ZTNFdmHvGHOFkd9371xoTcMVz2/CdVrCQ3owHKyaFYWwyTGqf
	 zfgwvpr4yRPNYUNGb7StwpFhSo3ykSnb2eJI2rf0lDWJ+Uh3opJ6AzhZR+kE2/yuN1O1r
	 2PUb8VRN675X0XkE4U1iXKzR8EPQfdECqv71eI3cJVXlO2kneEFclU0T8kgw0dsdYJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
	b=BxR7AscPF7jFKfYLkKrSXPIdhuYTrtGrDUPf20ouq5EqGbGfR/tTOMiVTGFQqmCJbtrG
	 wyfyiBkHW8WT1ZabOloKqcRKFD1hNA5s5VYNT1TyFuF6sSTneO6bygp4aKvMionGahRg0
	 FuOiqtzl4bRsFPPhEJV/nPQnpB+HPy8GMPjVbycFIo/ScqbmDrptdO5KpV0VTqY0cQMxs
	 Ctu/f1X72Fib94uZ2ZK/CmIgRBF8Bgcq3oTaRUyg9uDW1tFIDcztVemy1xYSH2P2t1Pe1
	 RPeBP5Mthdo9coJ8sM+4IlhaUcnzBD9szofy3sYXowWaqGuj4J0NOSY8TmJ2voNVimg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5UfAbjH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8997606A322
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 13:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8997606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5UfAbjH
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso2924816a12.2
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 05:40:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564432; cv=none;
        d=google.com; s=arc-20260327;
        b=Al4humU0ISDMfGBEct/1iv22UKrwF+fUV/zb0BgmDI9WyPPmKlCOo2eEgSsZuvKPD6
         RwpsMs/Er6+r403pZsw0kGKayV99KNxNgq+Orula3H9of/xK0mfogEOD/SpixrUNFe6K
         uJ7SH8tUfPplpHX1YDuvNMuiIBloJUko8XW0nC20Q7/zjMea1lTdncQURJbTpcJooLE3
         UmpvCg8mF57A3olT39RQeDfLtbgygRsCZpePOhI6X+o1qoZ9Jd8jaegI2ELCUt3bWJ4V
         iQWYbi06nW1sTNpTOJUYaTRWSsT/f7PSEN3vkKoWX01pmDCzwxds1qFNDcGCy46EQWCd
         uViw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
        fh=c44OStgR/Ufzt/XC36LWGz8jW6xNbTJo7OTckrAreRw=;
        b=I4Y5SI9ebvbgXIsPngpx7rhY5z7kXlfTOFLC9AH/Pc7qDL4ap8yCBeBdYdZX1zCzwP
         TtYYC2/Z7HdugJlpec0waSdByTjIPqIr7EjrjJF9Ea45Dw7fxjGQS/YOOXZPq070vndI
         K8+lCPwJaFlvFHP6rtGtRdlypfj/YBc7EArLhbOgTqfNw4Hsnk8Cdt9ypIn4BvvHJzfR
         FUCaq+I7Txv5KuHU6x8sYqOo1jAEzfTUioh8CBWwXzi7cieReD4zK0xzE8E6o1DWP6HE
         yyxmpSWJDlrZKPo4Y95BVDDLzlisBvm2jsE6zRBpDBthb2r2+I6pdRCjPKHGjp21SZme
         FARQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564432; x=1797169232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
        b=r5UfAbjHMYGsJK5a6+PpaAraZIkwBZ88kaBw0bnk78DLH5qNjFWKsLyX2l/HVtjrC3
         w9MmZXp2x/g3eZIHKbz2jtZlcCj7On/Ypx9X+V+d+zJK7QXVfVpOtgwib0CCQTm/aVBS
         axEGsNqlyZlNdsxEfjTH4xBwMRl0ehkriy8mJFWCknSurRWFWxSSSACWU87xpMR7LEGw
         dHAgEdPq+KYXVDrkkFX6NQpcK/PVJV03uTAjnmvgSPNpT3ACuRCkQxJ6U8rt13FgzuZu
         JHEq1NIN3jROdkXNxj6UVgMZn8iTsJjSJ342hP621YH9elXiwu8sPBUjCsqfSaB8BiVt
         pOhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564432; x=1797169232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
        b=KE27p3tEClIap8RfNYd0X6IkvD96Hi2TZyuty+A6+N/zQKb7/NG6OwaicweuOT77ln
         SPohEx3QFbGrW+H7/jzli64k34NC/Szj9zolFcGbftGIxPltdz1KGJUqyA6Ap9KNzUVU
         7pAdGhx65D9WxmAAg7epg4OsErPScbuEB7KRAN+4cn5kgIwOOsLWhtLK/7/fK8iVanr+
         Bs+S3wbk6aEHtT5cVBlNSQNyro5piNohRNEiC1mcdnCH83RKIAnLoe+PixCKhTC+bDlA
         LIeZ6FFfoC55puqkuLxKg3akCzVgYcTZ3bhitGCHunxw1HvA7Mil1GuvjyAQWVpLJLnL
         ax3g==
X-Forwarded-Encrypted: i=1; AL+hErGfRxDXEJQYLEejfkE6oPugDu6n6gU4ja/j2lhQImZfZjZNKUVKy9zc9MEsSiELszlRCivCd2pXTIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMKbChPsBCC5IP5weg4S73f0P6VdElQy2Xr8BsnabLeMpoKDR1
	S+h8ZVJba7C9JZc5ZcIEm6a6Pkaf5E40Ol3ltzNqWKDkZ/55VFLSrS7fNMwUaeV/h5B801M883i
	Oqp1RlaNNww/4yIeVvNFx/gCyLUxvUUI=
X-Gm-Gg: AZFdTZeB7e6T6oNy5RvtXH9IuqI8WrS0dW1dhNOZi9gv4mi42ANyNzUrWNLMTvZ4pmO
	WTa9zYi/0rH5MOhupXpjaRIT7bb0X8cjaZMyWAncCRr6XjE6QhNsGS9CZvfycz0I6f2/OnWL33Q
	ppVBmqUO6mpiF1y6pJ1fFJJHEBuAUNd3Xg4mPUDO+cGG8j72HxxGLDiagi6rVNDYRV2KnSIZ1Ub
	+vE93eOPCtN/DcPg3METmP4QQbT9CryosLDHeFC0yhbQXpX53qqlSjDv4N8b9o1USH+kx58ZXD8
	GGBhpUe9cBs64ruhB9IhdjYndD7Sp43Sa2QnVuNuUrfY3/vLaatcow5pGKU8iOLUTM2EP8HOxWr
	OOQSDrjykUCo7RbghDtUehY2Bi4Fqht+VtmCG2ZhTHY6xM87MkNCs5iIonCZxvyCRdsYseQ==
X-Received: by 2002:a05:6402:1f8f:b0:6b5:7fe8:5275 with SMTP id
 4fb4d7f45d1cf-6bcc1d221d4mr4606244a12.38.1796564431653; Sun, 06 Dec 2026
 05:40:31 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-7-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-7-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:40:20 +0100
X-Gm-Features: Aa3M54ogDOtkmMr4lnfbcFNx_i-9ntLRQXyuw17fR8o56BNrH6LO6peENQbHy-Y
Message-ID: <CAOQ4uxg00KrZjvDTOiA16treyPU2cqGVERD10+fOj8TJzcgFQA@mail.gmail.com>
Subject: Re: [PATCH v5 06/12] fs: add UAPI implementation of xflags masks to
 fileattr API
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add fa_xflags_rw_mask and fa_xflags_ro_mask to struct file_attr, both
> __u64 to match fa_xflags' size, and bump FILE_ATTR_SIZE_LATEST to
> FILE_ATTR_SIZE_VER1.
>
> Add FSX_FILEATTR_MASK macro to define VER1+ xflags, even though we have
> none yet, since it makes the code clearer.
>
> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use masks,
> otherwise normal FS_IOC_FSSETXATTR semantics are used.
>
> Without AT_FILEATTR_MASKS:
> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip new
>   xflags added in or after VER1, so older programs doing RMW don't pass
>   them back on SET;
> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
>   fa_xflags_ro_mask is non-zero; if they're zero, convert the input as
>   necessary for masks filesystems or do normal RMW for non-masks
>   filesystems.
>
> With AT_FILEATTR_MASKS:
> - on GET: if the filesystem supports masks, they will be filled,
>   otherwise they will be zero, either way return the full struct;
> - on SET: convert the input as necessary for non-masks filesystems or
>   pass the input directly to the filesystem if it supports masks; if the
>   rw_mask is 0, reject it with -EINVAL; also reject with -EINVAL if a
>   value xflag is in fa_xflags_rw_mask and it's cleared in fa_xflags, but
>   the value field is non-zero.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c             | 104 ++++++++++++++++++++++++++++++-------
>  include/linux/fileattr.h   |   9 +++-
>  include/uapi/linux/fcntl.h |   6 +++
>  include/uapi/linux/fs.h    |  31 ++++++++++-
>  4 files changed, 127 insertions(+), 23 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 2cc06b5117f8..8b9785447e72 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -116,10 +116,10 @@ int vfs_fileattr_get(struct dentry *dentry, struct =
file_kattr *fa)
>                 return error;
>
>         if (fa->has_masks) {
> -               fa->fsx_xflags_rw_mask &=3D FSX_FSXATTR_MASK;
> -               fa->fsx_xflags_ro_mask &=3D FSX_FSXATTR_MASK;
> +               fa->fsx_xflags_rw_mask &=3D FSX_FILEATTR_MASK;
> +               fa->fsx_xflags_ro_mask &=3D FSX_FILEATTR_MASK;
>         }
> -       fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
> +       fa->fsx_xflags &=3D FSX_FILEATTR_MASK;
>
>         return 0;
>  }
> @@ -128,10 +128,13 @@ EXPORT_SYMBOL(vfs_fileattr_get);
>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>                                   struct file_attr *fattr)
>  {
> -       __u32 mask =3D FSX_FSXATTR_MASK;
> -
>         memset(fattr, 0, sizeof(struct file_attr));
> -       fattr->fa_xflags =3D fa->fsx_xflags & mask;
> +       /* Pass the masks to userspace if underlying fs uses them. */
> +       if (fa->has_masks) {
> +               fattr->fa_xflags_rw_mask =3D fa->fsx_xflags_rw_mask;
> +               fattr->fa_xflags_ro_mask =3D fa->fsx_xflags_ro_mask;
> +       }
> +       fattr->fa_xflags =3D fa->fsx_xflags;
>         fattr->fa_extsize =3D fa->fsx_extsize;
>         fattr->fa_nextents =3D fa->fsx_nextents;
>         fattr->fa_projid =3D fa->fsx_projid;
> @@ -167,15 +170,50 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>                                  struct file_kattr *fa)
>  {
> -       __u64 mask =3D FSX_FSXATTR_MASK;
> +       bool use_masks =3D fa->use_masks && fa->has_masks;
> +       u64 mask =3D use_masks ? FSX_FILEATTR_MASK : FSX_FSXATTR_MASK;
> +       u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
>
>         if (fattr->fa_xflags & ~mask)
>                 return -EINVAL;
>
> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
> -       fa->fsx_extsize =3D fattr->fa_extsize;
> -       fa->fsx_projid =3D fattr->fa_projid;
> -       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +       if (!use_masks) {
> +               fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_M=
ASK);
> +               fa->fsx_extsize =3D fattr->fa_extsize;
> +               fa->fsx_projid =3D fattr->fa_projid;
> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +               return 0;
> +       }
> +
> +       if (rw_user_mask & ~FSX_FILEATTR_MASK)
> +               return -EINVAL;
> +
> +       /*
> +        * Pass xflags clamped to the rw_mask, so the rest of the code ca=
n
> +        * assume that if a flag is not in fsx_xflags, it isn't being cha=
nged.
> +        */
> +       fileattr_fill_xflags(fa, fattr->fa_xflags & rw_user_mask);
> +       fa->fsx_xflags_rw_mask =3D rw_user_mask;
> +
> +       /*
> +        * For value attributes, clearing the xflag bit in fa_xflags whil=
e
> +        * selecting it in rw_mask requires the field value to be 0, to p=
revent
> +        * accidental resets.
> +        */
> +       if (fa->fsx_xflags & FSX_EXTSIZE_MASK)
> +               fa->fsx_extsize =3D fattr->fa_extsize;
> +       else if ((rw_user_mask & FSX_EXTSIZE_MASK) &&
> +                fattr->fa_extsize)

nit: this line break seems unneeded and break the flow
FS_XFLAG_COWEXTSIZE doesn't do it

> +               return -EINVAL;
> +       else
> +               fa->fsx_extsize =3D 0;
> +
> +       if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +       else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowext=
size)
> +               return -EINVAL;
> +       else
> +               fa->fsx_cowextsize =3D 0;
>
>         return 0;
>  }
> @@ -377,7 +415,7 @@ static int fileattr_set_prepare(struct inode *inode,
>                               struct file_kattr *fa)
>  {
>         u32 rw_user_mask =3D fa->has_masks ?
> -                          fa->fsx_xflags_rw_mask : FSX_FSXATTR_MASK;
> +                          fa->fsx_xflags_rw_mask : FSX_FILEATTR_MASK;
>         u32 changed =3D 0;
>         int err;
>
> @@ -593,7 +631,8 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __=
user *, filename,
>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST)=
;
>
> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
> +       if ((at_flags &
> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) =
!=3D 0)
>                 return -EINVAL;
>
>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
> @@ -602,7 +641,10 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>         if (usize > PAGE_SIZE)
>                 return -E2BIG;
>
> -       if (usize < FILE_ATTR_SIZE_VER0)
> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1=
)
> +               return -EINVAL;
> +
> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1=
)
>                 return -EINVAL;
>
>         CLASS(filename_maybe_null, name)(filename, at_flags);
> @@ -627,6 +669,17 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>                 return error;
>
>         fileattr_to_file_attr(&fa, &fattr);
> +       /*
> +        * Caller doesn't know about masks, so it also doesn't know about
> +        * xflags added in or after VER1.
> +        * Zero out the masks and strip VER1+ xflags.
> +        */
> +       if (!(at_flags & AT_FILEATTR_MASKS)) {
> +               fattr.fa_xflags &=3D FSX_FSXATTR_MASK;
> +               fattr.fa_xflags_rw_mask =3D 0;
> +               fattr.fa_xflags_ro_mask =3D 0;
> +       }
> +
>         error =3D copy_struct_to_user(ufattr, usize, &fattr,
>                                     sizeof(struct file_attr), NULL);
>
> @@ -646,7 +699,8 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __=
user *, filename,
>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST)=
;
>
> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
> +       if ((at_flags &
> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) =
!=3D 0)
>                 return -EINVAL;
>
>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
> @@ -655,7 +709,10 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>         if (usize > PAGE_SIZE)
>                 return -E2BIG;
>
> -       if (usize < FILE_ATTR_SIZE_VER0)
> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1=
)
> +               return -EINVAL;
> +
> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1=
)
>                 return -EINVAL;
>
>         error =3D copy_struct_from_user(&fattr, sizeof(struct file_attr),=
 ufattr,
> @@ -663,9 +720,9 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __=
user *, filename,
>         if (error)
>                 return error;
>
> -       error =3D file_attr_to_fileattr(&fattr, &fa);
> -       if (error)
> -               return error;
> +       if (!(at_flags & AT_FILEATTR_MASKS) &&
> +           (fattr.fa_xflags_rw_mask || fattr.fa_xflags_ro_mask))
> +               return -EINVAL;
>
>         CLASS(filename_maybe_null, name)(filename, at_flags);
>         if (!name && dfd >=3D 0) {
> @@ -682,6 +739,15 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>                         return error;
>         }
>
> +       if (at_flags & AT_FILEATTR_MASKS) {
> +               fa.has_masks =3D true;
> +               fa.use_masks =3D true;
> +       }
> +
> +       error =3D file_attr_to_fileattr(&fattr, &fa);
> +       if (error)
> +               return error;
> +

What is the reason to move this call after the path lookup?
It changes the user visible error for invalid input, e.g. invalid
fa_xflags on a non-existing path now returns ENOENT instead of EINVAL.

I see no reason to do it and it is inconsistent with the get syscall.

With those monir comments fixed you may add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
