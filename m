Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796502341;
	b=NIB5QnxPvh5NlM87UZsNWu+YSJx3Prk1j54IluBuu1iDRbUdEqVRttFRnzsHHskZvPQn
	 aKKUi/sKz2Zw7vtbiyd3rYRZQy1IlsKFElg1kL45oK+i/M67fLCi9giTbt9wrPlj7dDE5
	 vHmf9zk91wu1I9dkpNB78Y2LT3Xr7Rx5fdpnRMlGn86TmRYaHGsUYDUs48X6+vaOiVKqW
	 F6S9ngn050EIui3BMqIgZT1ewKDp2VCW/k9qGJ6fXYn+jxJkTuzwPIz28pamNKQGgjtwZ
	 v9wFGULnJsB8B+lxPeVmezFPGcmwRTkbBaeekTZwpjRwut8UA1u97brD0kY7XrP4rKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796502341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
	b=lY1WkvGlau5DjYbJTqKWJkk4CEEFDmZN4yZJ5dopmyuyRWqkKUIKgn3IRIgiLaEyGJoa
	 EqcZZy720lUWsYqq7/CTH/0GSsWNFO88UyqlhBiAQ0AL/+WWRaH0M1Z8rTXXMXY7oMYny
	 +9UuZgjb8WRRNQN5GAjprTBlKfmvXR5uRcsc2/PJ/CeIDUDAxf+ryEXr6K5eLkrlB5ljF
	 OyumRIir6zLNLuuGoXUMQEe8cs3PUNBIQYNKmEVm05tkPNs1xEFZXUf4aVv5T/bq2TBGP
	 cxXZ7usHYAIgZsavFlvTAZd/SroFsM8C+EA/OA//RU+vCsAU9KbVEsSrdVRlSrMvhHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9Sd72hS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AE3606A330
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 20:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AE3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9Sd72hS
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so2702537a12.2
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 12:25:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796502339; cv=none;
        d=google.com; s=arc-20260327;
        b=Htdgs/w/VsDrzh4Yx0F+ova8jr7MU4pMgkSwYKLcNLTLj9jwZ4R3bv4d7DK4j/jmZN
         Te2J/HjkSJjLFkFvwfSiiDiTde+VspC3o9h/jr87aIJoydqokBRQp5qGebhynlwWwA7i
         sObHf/o6R7VRO0IhEWeCC8zQHN/12mOJ09AzXuJAwsFRSLRRp6BwX8YENHrkYAS/5eSX
         RMih3Me7/o1x0b2n8WmLJ5bG3to2c02F8OvvLIK7lCICHgYiWZMYGOJEo0elbyhQ43lW
         yHU0+RIveOMJj2LCH8+M3NAckylRZuTM5pvVSd2xm7mg4PbfWD7TvHIcUHkmq3AyQaIf
         VGYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
        fh=NI0LPlAzo5CIMD+YHUOXh19XY+nSz+5KSPKRq1l1tZM=;
        b=QuRdPqGtnItr33Q/gLtgi8wE2TDNMMAH2YTjjOJpYRvSJGUq5r27FqYj8mVyhwWEu4
         Z+3TouYcX+3mJgpcbiCrI7zOR9ehREzVnsgHpgN8sC3vdv1ssEEyqnPzrdliNguNw7rH
         KtuhNGY3T+gK1CtIHJVvZnyKyebF8nd980P7GXCRnwYDK1IczK/HeBzV5oQ6XAa0lmSb
         CxFzwEex+Qv6Kk4nkbBgOalD32hjB8+9gIcn4+D6AY/Gi7uYnDVZe7m+FJxATSpla+7V
         UGCHz6zkqwGD92V01LfjS4cP6Wp5hN7IBIS/nsebplnf7niFmj8nZmqt781ZheRUfc6/
         oSDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796502339; x=1797107139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
        b=m9Sd72hS9xu5WVZ1o9uRfK4S7OnWFkS3iKJogIqkQuBrMZdnTzKAnr8I0kHAXSA0s2
         GiaA24cZ+Ch9YDvI3MBltt1bs7eML/nP/yKg3qIcSbLy2ku6ZXK4N3dJ5pJNZSdbEA+k
         HCxZ/SFcBxNFlyZQVQ690LNkkPCL92qazk4R55WmES/H6aG4NgiBcQ5qUXGTWOzaTicF
         S0cb4KZsZUW82nbnUrcLlPRoabPkcX9Pt9nRRK2reVh69GU6KssuOFbSiRLS3Y7xlXia
         RT5M2fc7mlw+crxdJwvyyG2Zlx95DbWwvCKFDKu34O5XgthNQdqx1JFqcRQ8HV8lRwOj
         MJXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796502339; x=1797107139;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
        b=z3itOxRA1CirXgavsprMLkqEQTCjEBdCX3PN7yADGge7VL2Ia/aS7pmLL+sUoJ+U4m
         PrjoSmGEPGRE8ymUt83I1q0TrFixto9iBg9lQ2In5EXpj8MwRXVK0d0OeoKe/ru7mrx5
         PJn2PHs4ysihoo6GiSmPxEXjgh6Un2exU2EePSWYIJaTF7AGTYSYXsT/KlrXgrWktcj0
         4CjipAnWntB0CoG+iwyTxwWJI+aspWpz98ye0fbLM0Wgz26joX3MRQgUPVRU1Ivmn6o5
         6mgYEfY1fc4a17xpJH54Av4SrDRWXBZne1ABVXPoeO4Xzl3ftgUXFp99cgJBaf1y8yz5
         y/iQ==
X-Forwarded-Encrypted: i=1; AL+hErHF7In63sJPZST4AX0as4PLhPMLyCMkn5qpvtn8P0tikWlYadvooDvHc0A0LR5t1VsCZfnq/4pspZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyrUDBSNFKTO4B1ap5qyU3ja23tLqsVK3ZeAWyuewWzbMTW9Y1
	EXDOFNQzLsnqzqV1XNUopnWV1aAROYKCvEN+crvnSgrzaNHjWDbrSrg2iXLGMbadowhQ3dWvA1n
	YFjdW7J69anS2o8jlhxmvKXVF09qS9HQ=
X-Gm-Gg: AZFdTZcGFFevbbL9H+WzpFGQFq63wmdzGES9XvkIr5O1/XRehrUKZ1KKGyn141I5kgE
	Aui/xjr1OdtQYYyboSSkrmeI6lcKS5uv/xMQWUr/VUgvGJ31+KoEmg3RFV5eS6m2JBB8eWXgXcz
	dZhundcyPJb7OZnptrftlf/3ApUT1xrg7XZ3QTVrxHJtqGuFBqtdu8Laxq7dyriD3IhzklO4uPM
	td7KJWDsFm+xie6fjel6rCeiIXPp97SHNkkrTlN+Cqg3kXTQmdk+T3TuSCqI9XKvwNN8LyT9pUA
	jmzNEyQuWMWzfHgYYF4EMi5WYjXnAJ6Lm+aKhU46dtyvk6fsfm7x2w7Inc5eraSl2DNQD+ZGj+i
	LecRbJLz+Eyah8qZWmmoCQmIEUrEAqHUurqjXsKO4Ic6XhKlT+GnBkC7LLhbnMtn3DdDGcYE=
X-Received: by 2002:a05:6402:234b:b0:6bc:df72:a575 with SMTP id
 4fb4d7f45d1cf-6bcdf72b008mr1322558a12.12.1796502339260; Sat, 05 Dec 2026
 12:25:39 -0800 (PST)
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
In-Reply-To: <20261205142411.164484-11-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:25:27 +0100
X-Gm-Features: Aa3M54qzTN2fyZ5QmZ34rEb_wUZfHEQQ3UD8UERuHaH5fGIsoJ5CsUB-S7zpnH8
Message-ID: <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> xflags instead of FS_*_FL flags.
>
> Add macros for NTFS specific RW and RO xflags.
>
> Add fileattr_fsx_ok() helper to let filesystems that support xflags
> check for unsupported xflags and value fields being passed.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>

This is nice :)

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

> ---
>
> The robot suggested the _ok suffix and it works very well IMO.
>
>
>  fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
>  include/linux/fileattr.h | 30 +++++++++++++++++++++++++
>  2 files changed, 56 insertions(+), 22 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 7882e256133e..68e66e7912ca 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file =
*filp)
>         return 0;
>  }
>
> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> +                       FS_XFLAG_CASEFOLD)
> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> +
>  /*
>   * ntfs_fileattr_get - inode_operations::fileattr_get
>   * @dentry: dentry to report the flags of
> @@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct=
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
> @@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> +       u32 allowed =3D NTFS_RW_XFLAGS;
>         u32 readonly =3D 0;
>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>         unsigned int new_fl =3D 0;
> @@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> +       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
>                 return -EOPNOTSUPP;
>
>         /* chattr passes the unchanged read-only flags back to us too. */
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> +               readonly |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> +               readonly |=3D FS_XFLAG_ENCRYPT;
>         if (fa->flags_valid &&
> -           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
> +           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT)))
>                 return -EOPNOTSUPP;
>         allowed |=3D readonly;
>
>         /* Case folding is a read-only, mount-wide property. */
>         if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_CASEFOLD_FL;
> -       if (fa->flags & ~allowed)
> +               allowed |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->fsx_xflags & ~allowed)
>                 return -EOPNOTSUPP;
>
>         forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> +       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
>                 return -EPERM;
>
> -       if (fa->flags & FS_IMMUTABLE_FL) {
> +       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>                 new_fl |=3D S_IMMUTABLE;
>                 /* Do not persist an immutable bit derived from the mount=
. */
>                 if (!forced_immutable ||
>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
>                         linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
>         }
> -       if (fa->flags & FS_APPEND_FL) {
> +       if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>                 new_fl |=3D S_APPEND;
>                 linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
> -       if (fa->flags & FS_NODUMP_FL)
> +       if (fa->fsx_xflags & FS_XFLAG_NODUMP)
>                 linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> -       if (fa->flags & FS_NOATIME_FL) {
> +       if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>                 new_fl |=3D S_NOATIME;
>                 linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>         }
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 4779aaf81b9f..d62b1cafea84 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -99,6 +99,36 @@ int copy_fsxattr_to_user(const struct file_kattr *fa, =
struct fsxattr __user *ufa
>  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
>  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
>
> +/**
> + * fileattr_fsx_ok - check if fileattr flags and values are supported
> + * @fa:                pointer to the input request
> + * @supported: bitmask of supported FS_XFLAG_* xflags
> + *
> + * Used in ->fileattr_set() by filesystems that support setting xflags b=
ut do
> + * not support masks.
> + *
> + * Return: false if @fa contains xflags not present in @supported or if =
any
> + * value field is non-zero while its xflag is not in @supported, true
> + * otherwise.
> + */
> +static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
> +                                  const u32 supported)
> +{
> +       if (fa->fsx_xflags & ~supported)
> +               return false;
> +
> +       if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
> +               return false;
> +
> +       if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
> +               return false;
> +
> +       if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
> +               return false;
> +
> +       return true;
> +}
> +
>  /**
>   * fileattr_has_fsx - check for extended flags/attributes
>   * @fa:                fileattr pointer
> --
> 2.56.1.dirty
>
