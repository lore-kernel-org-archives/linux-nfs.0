Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796501370;
	b=RrDL80VWbqXTzAloSas7auipRGHvEMlKW5XmgFTbEAajkpUjcigQVwnaxD1fK6HwuEc5
	 qKYGxEfdDXJrEVTzkRpdFwTFwhzgkfxmkHw4ey/1RGnPlG7w4CFZS1mThHn3g03aWw2zO
	 mRsIpdi8ET1c5ynP/BB2flm2Ua2j0RGf/AMZg/wy0KZUpXt/hMAqG3fmjySdrGdgYe8Ih
	 OcdtzND+zL0NX7DE3dILsM/RHhNdUa7J5S4XjpmsbIItTlyMd2lUSiyD5nrVqgZ/hU+Lc
	 Tf5RiSxAtk6pmpmLVG55lCmtNkS0QsfBcU0K5vpXX0dfJRo1ghsir8XiJqMLBM0Rz1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58rqVUTUEaN8+PO3BaDZj7vl5G/Pt6fW+CEp8L6kQ+k=;
	b=y4qUBY/V0uS0aIvgNKcMtLeRk67XJzhYOjWk2/0IQJjWwFG4R5UxzsWJSN7KrcY58YFx
	 KrcAQU+KFre1/Na1jhU+SGfpfK4JiHJhubqSPJ5SQkSsCM5xMptTNKMisUKbK8a9BCvHn
	 0eK2XL+sS6zU3dzDlVJvyWPvpoc+zZ4TV8oHGnJcLwMxFgx7iE2ld5nv9C7wO4NiFir5B
	 Sztm4UeImDfgn6KSkFaYzkLppeDLgOQfmQcNk6DXqoisiJhSUn0tISbijMho+n4C70fpp
	 wnMMsMP8jGqZkXLAneY8dJZlA+Mhi2tBSXycuJjr/blMR5Wt4sz7ueTa0V5/HIJIyLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HT5hirmo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77529606A335
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 20:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77529606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HT5hirmo
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2267279a12.1
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 12:09:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796501369; cv=none;
        d=google.com; s=arc-20260327;
        b=WtOoCDl8/qFx3XYhoKiCQz3gplQHIax+oACccgXQiJ4fC3M7guDeK9b74Wi7D7sAPf
         Uu/Tfb+XtVkHP/Ckdsa8VMC9+2LEy+22cf+Vn70rpw+hgFKLChxG+UF9oiwgLumkv5WA
         67AFQ/FLaCui8tZcP0HeHAD5JktgZzHjFeovZPlY/+QDGEoXPjDhkNi0oLR0niBttjRL
         JfPmIQmRluncY9ZCEmHQx7dQsbhrFcyE4WWyH4OjIFccasA5EXpSAL4TSWf72r+3s0yb
         y/VAQFaXhj8oWNCWTdXPtp6+qUpDTTd8iY9OpmWXp2zrbTiafgxzJ1YU/rQsfWbEkE4p
         tqkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58rqVUTUEaN8+PO3BaDZj7vl5G/Pt6fW+CEp8L6kQ+k=;
        fh=3OV1pmNJXpwKCyu/MqJkIMdq8/j9JGjePNK5HCLNW4M=;
        b=MrYi6/4amzQyV5yFoTN8uoxU2Xn7+yLUfWqv6QCITbodXIxMg9rRj+ETvud4AJDKXg
         bXNheOC1letOdpxuBLcua2LyxDW1z+gmfx5STtZgcv8V77Z0EoGfRfvGP3LLrtf3ecgI
         ezLKACdM5yWmbnzxOcWvQfFlbkXcq/RNMRLmtqzXhSdtNsRx5KIUfP5vzCpZXQyrepWX
         h/+HScHwvM+wRtMYvoLfRJBLV2sFixmh3vuXHxCIzjloCM0MEynIrQ0prqgdqS5Q5KaS
         PpcOAOX4V1f/57DninSsU61xKOxmpcOXJBrS/xT4ADBbRQoRday0a+PvI3qlPV5LB8fF
         4WwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796501369; x=1797106169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58rqVUTUEaN8+PO3BaDZj7vl5G/Pt6fW+CEp8L6kQ+k=;
        b=HT5hirmoMVKkIpObiiy2ubo/Sp83sWOgJicz05RShl2Z7q/uEkGpPDuWrotvyBtZMz
         SAO5N7WP58ODLmIgfwPZpxYtlUN1TWlM+61W7dPHY6X1YWXwa9jafKmnspkZmSNW/r7y
         vNJ5IAHlaAsJepcACmPuwNsJHPSOKkDBS4mbjHulWArEYmBpPxpdzSlxfA1vWlUk8cjI
         3a1hM6yObi98AcMQeQkAAr21D6cM9HfMGUNcnziAKwgRmKJL0yh03WQ3YcUXA4h9RVIr
         k35tUypMo3r+f8W6L4cd/G5fkgtROlBIfZqEEbDkcrtiWJmyvAqrpkgayiqf5dDQutmj
         lRtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796501369; x=1797106169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58rqVUTUEaN8+PO3BaDZj7vl5G/Pt6fW+CEp8L6kQ+k=;
        b=2xbZE9ApjuO2F2C4kJPwhQB/iIMNDHOJxMJS7AKTglJl2fuhZJuyF2ebTcPxBsPHus
         Xz+9cKz2O0y9eFf+lolKYA8m8NoGA/oul1ZTqiCIbNC2R4rsTdBi4yDVL2xdxJzk8LES
         EwHKqSBeVA2moT+McJRHw2a5NGZq1wf6B6d5l0nuBN+rWhvVTQGyHI1QUBoqk8VMshUH
         zy0c+eTLGavHyZgHpwmd3ro13FkNUSLqC5YJm/OPCAkBqMpqAPa89/t4Z6FoGHT7YL/0
         GXtY1mwCSEGrpuxfP8FYrQ1enBiaJHzYvSKGbtTmV7UvnX9wqOPLDKrR8RTUXXD+OLUP
         6L3w==
X-Forwarded-Encrypted: i=1; AL+hErG9nAhyJU1MBG1C+hic5O43VbTSFXaTWYieq3QDa9b3r6p8mENOyAQg2R7YO7eYObMjEI7CBJtpyBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW8thBFHvSXn9ltuVjDcIHD/BE+9u2504r94jtanOoswjxB/4R
	lo1FGIU/UdzqqixEXfjmMkzQdW8R32OLYEZoiyD0agPGTHds9qK2k7+LKzyfSoSnZlaRFlh+0VA
	7WPfRKdOXnuh0+wB4B0rfhCqCXWixRTg=
X-Gm-Gg: AZFdTZcUE5EE6ZXT5OJzjrCL9wCt+Rx8AwGPWyIAiX4qosGNwRAapivNZlcCU1c9W31
	9ivqxjG2fcemxCziBLmnZqHPx7dt82lhwWqonjNrcXeEj483voUKF1F5QQqxo4ele/EGzSW3jeS
	BiqsBmEovnjRd4OvEs4FXhMtVxQwjKtcRzb4MEZiWwAS1WZdnbWUP2fepWkIDZb4cnaaVvo+STP
	Se05y7WZTObTo+R1xGR2YOKx+fhbKWgd0IVMP3ROpow4xgINrc+rMHPvWfeXa3RBWvACUFKJrXq
	SLjidSusBGdhflEZbBczFVndq+ggzce8wRPSibd9i9NfJfVDSXn6fcU30xKaktO6xgslXLaJmE8
	vYoIH7rm4GVO6EQ0eI4Ow+rm6+IxXr5mF/a6X+1yu2/nmHHTNdz1HTtWRJVzAK+LCP+saew==
X-Received: by 2002:a05:6402:13c8:b0:6b7:6c8:70d5 with SMTP id
 4fb4d7f45d1cf-6bcc0bf5855mr2969415a12.3.1796501368577; Sat, 05 Dec 2026
 12:09:28 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-3-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-3-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:09:16 +0100
X-Gm-Features: Aa3M54onRNw4KwrbC67I1VpFXaSbEK4zei7NcfKHHJJ2XK_vZ22jrj-187ID4eE
Message-ID: <CAOQ4uxgfm6kqvGvDAXx2KtV43gKMcMmyDudAcCDeW_eod9iQ=A@mail.gmail.com>
Subject: Re: [PATCH v5 02/12] fs,overlayfs: rename FS_XFLAGS_MASK and shorten
 other internal macro names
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
> Rename FS_XFLAGS_MASK to FSX_FSXATTR_MASK and make the internal xflags
> collection macros' names shorter so the code that uses them can be
> cleaner and more readable.
>
> Add an explanatory comment for FS_COMMON_FL/FSX_COMMON, FSX_RDONLY_MASK
> and FSX_FSXATTR_MASK, so it's clearer which xflags they include.
>
> Also add FSX_EXTSIZE_MASK to avoid long lines caused only by OR'ing
> FS_XFLAG_EXTSIZE and FS_XFLAG_EXTSZINHERIT.
>
> Don't touch the names of the actual xflags macros as those are exposed
> to userspace so they can't be easily changed.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Sorry, dropped Reviewed-by: Amir Goldstein <amir73il@gmail.com> because
> I added FSX_EXTSIZE_MASK.
> (Wasn't sure if I could keep it or not)

As long as you say what you change the re-review is easy so now
may restore my RVB thanks.

One comment though

fs,overlayfs: rename FS_XFLAGS_MASK...

lose the ",overlayfs" prefix please - it's out of context and
a very robotic thing to do.

The commit message is NOT a list of changed subsystem

THIS is an fs: change. As such it can affect several filesystems
it happens to affect only one (overlayfs)

Thanks,
Amir.

>
> Thanks.
>
>  fs/file_attr.c           | 16 ++++++++--------
>  fs/overlayfs/copy_up.c   |  2 +-
>  fs/overlayfs/inode.c     |  2 +-
>  include/linux/fileattr.h | 34 +++++++++++++++++++++++-----------
>  4 files changed, 33 insertions(+), 21 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 0f2975c9b7bc..cc1621d3b710 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -102,7 +102,7 @@ EXPORT_SYMBOL(vfs_fileattr_get);
>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>                                   struct file_attr *fattr)
>  {
> -       __u32 mask =3D FS_XFLAGS_MASK;
> +       __u32 mask =3D FSX_FSXATTR_MASK;
>
>         memset(fattr, 0, sizeof(struct file_attr));
>         fattr->fa_xflags =3D fa->fsx_xflags & mask;
> @@ -122,7 +122,7 @@ static void fileattr_to_file_attr(const struct file_k=
attr *fa,
>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __u=
ser *ufa)
>  {
>         struct fsxattr xfa;
> -       __u32 mask =3D FS_XFLAGS_MASK;
> +       __u32 mask =3D FSX_FSXATTR_MASK;
>
>         memset(&xfa, 0, sizeof(xfa));
>         xfa.fsx_xflags =3D fa->fsx_xflags & mask;
> @@ -141,12 +141,12 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>                                  struct file_kattr *fa)
>  {
> -       __u64 mask =3D FS_XFLAGS_MASK;
> +       __u64 mask =3D FSX_FSXATTR_MASK;
>
>         if (fattr->fa_xflags & ~mask)
>                 return -EINVAL;
>
> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FS_XFLAG_RDONLY_MASK=
);
> +       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
>         fa->fsx_extsize =3D fattr->fa_extsize;
>         fa->fsx_projid =3D fattr->fa_projid;
>         fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> @@ -158,7 +158,7 @@ static int copy_fsxattr_from_user(struct file_kattr *=
fa,
>                                   struct fsxattr __user *ufa)
>  {
>         struct fsxattr xfa;
> -       __u32 mask =3D FS_XFLAGS_MASK;
> +       __u32 mask =3D FSX_FSXATTR_MASK;
>
>         if (copy_from_user(&xfa, ufa, sizeof(xfa)))
>                 return -EFAULT;
> @@ -166,7 +166,7 @@ static int copy_fsxattr_from_user(struct file_kattr *=
fa,
>         if (xfa.fsx_xflags & ~mask)
>                 return -EOPNOTSUPP;
>
> -       fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FS_XFLAG_RDONLY_MASK);
> +       fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FSX_RDONLY_MASK);
>         fa->fsx_extsize =3D xfa.fsx_extsize;
>         fa->fsx_nextents =3D xfa.fsx_nextents;
>         fa->fsx_projid =3D xfa.fsx_projid;
> @@ -247,7 +247,7 @@ static int fileattr_set_prepare(struct inode *inode,
>
>         /* Extent size hints of zero turn off the flags. */
>         if (fa->fsx_extsize =3D=3D 0)
> -               fa->fsx_xflags &=3D ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZIN=
HERIT);
> +               fa->fsx_xflags &=3D ~FSX_EXTSIZE_MASK;
>         if (fa->fsx_cowextsize =3D=3D 0)
>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
>
> @@ -290,7 +290,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, s=
truct dentry *dentry,
>
>         /* initialize missing bits from old_ma */
>         if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
>                 fa->fsx_extsize =3D old_ma.fsx_extsize;
>                 fa->fsx_nextents =3D old_ma.fsx_nextents;
>                 fa->fsx_projid =3D old_ma.fsx_projid;
> diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> index c147ad155b79..20f369863faf 100644
> --- a/fs/overlayfs/copy_up.c
> +++ b/fs/overlayfs/copy_up.c
> @@ -220,7 +220,7 @@ static int ovl_copy_fileattr(struct inode *inode, con=
st struct path *old,
>         newfa.flags &=3D ~OVL_COPY_FS_FLAGS_MASK;
>         newfa.flags |=3D (oldfa.flags & OVL_COPY_FS_FLAGS_MASK);
>
> -       BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
> +       BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FSX_COMMON);
>         newfa.fsx_xflags &=3D ~OVL_COPY_FSX_FLAGS_MASK;
>         newfa.fsx_xflags |=3D (oldfa.fsx_xflags & OVL_COPY_FSX_FLAGS_MASK=
);
>
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index f1c6df39d0ae..92df4f5c071e 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -709,7 +709,7 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
>  static void ovl_fileattr_prot_flags(struct inode *inode, struct file_kat=
tr *fa)
>  {
>         BUILD_BUG_ON(OVL_PROT_FS_FLAGS_MASK & ~FS_COMMON_FL);
> -       BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
> +       BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FSX_COMMON);
>
>         if (inode->i_flags & S_APPEND) {
>                 fa->flags |=3D FS_APPEND_FL;
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 09e32b84e02a..79371aa93a61 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,37 +3,49 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> -/* Flags shared betwen flags/xflags */
> +/*
> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
> + * flavor. They must NOT include flags that are read-write via one API f=
lavor
> + * and read-only in another (e.g. CASEFOLD).
> + */
>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
>          FS_PROJINHERIT_FL | FS_VERITY_FL)
>
> -#define FS_XFLAG_COMMON \
> +#define FSX_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
>          FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
>
> -/* Read-only inode flags */
> -#define FS_XFLAG_RDONLY_MASK \
> +/*
> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
> + */
> +#define FSX_RDONLY_MASK \
>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
>          FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
>
>  /* Flags to indicate valid value of fsx_ fields */
> -#define FS_XFLAG_VALUES_MASK \
> +#define FSX_VALUES_MASK \
>         (FS_XFLAG_EXTSIZE | FS_XFLAG_COWEXTSIZE)
>
>  /* Flags for directories */
> -#define FS_XFLAG_DIRONLY_MASK \
> +#define FSX_DIRONLY_MASK \
>         (FS_XFLAG_RTINHERIT | FS_XFLAG_NOSYMLINKS | FS_XFLAG_EXTSZINHERIT=
)
>
>  /* Misc settable flags */
> -#define FS_XFLAG_MISC_MASK \
> +#define FSX_MISC_MASK \
>         (FS_XFLAG_REALTIME | FS_XFLAG_NODEFRAG | FS_XFLAG_FILESTREAM)
>
> -#define FS_XFLAGS_MASK \
> -       (FS_XFLAG_COMMON | FS_XFLAG_RDONLY_MASK | FS_XFLAG_VALUES_MASK | =
\
> -        FS_XFLAG_DIRONLY_MASK | FS_XFLAG_MISC_MASK)
> +/* Flags for fa/fsx_extsize value fields */
> +#define FSX_EXTSIZE_MASK \
> +       (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)
> +
> +/* Flags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
> +#define FSX_FSXATTR_MASK \
> +       (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
> +        FSX_DIRONLY_MASK | FSX_MISC_MASK)
>
>  /*
>   * Merged interface for miscellaneous file attributes.  'flags' originat=
es from
> @@ -69,7 +81,7 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fla=
gs);
>  static inline bool fileattr_has_fsx(const struct file_kattr *fa)
>  {
>         return fa->fsx_valid &&
> -               ((fa->fsx_xflags & ~FS_XFLAG_COMMON) || fa->fsx_extsize !=
=3D 0 ||
> +               ((fa->fsx_xflags & ~FSX_COMMON) || fa->fsx_extsize !=3D 0=
 ||
>                  fa->fsx_projid !=3D 0 || fa->fsx_cowextsize !=3D 0);
>  }
>
> --
> 2.56.1.dirty
>
