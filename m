Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335862;
	b=jBaz7D3mYDV9mhtBVOEN+5hqetBYDEUWNwfr4QmWTqQoWnDTpl77kmfEpo2SMnVDzPB3
	 RunzsnTZNO1yxkOnifH1efUh9m1YmtJdakhTnLXfX9PMc+BoDcUZwEra2VQoiKI9Wj5Sp
	 mZJBTfnfmAbe8SxUTDZqFCgl7ezj3XgCpxXmdntOw7IXD/yvBUq4cBpGYN7kvq0kYzGun
	 KaYBNWExsmaBfG4xKxk7z5rP0a1sh6MdHIPbdA8C4Gw4s0HgKrUTa/5tBEVuIfbNCZH2E
	 +LQlywHnhPTZqgVike5sgNhw+XO3qkPzhR0zNBjs+Ea2EfyvfNRdhBU9FOitpIpduCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=PMREX0Vl3if8rEHO6vxL+kSFa7QGANGy9LfISrRsixQ=;
	b=0Z4LGmmN+YhPBgIN7IzETHWOTbMAaVVkkPloGn2fA6V5UZstqe1MoHXleF8UJZmWgflQ
	 O3ELyGgf4dbFz/DErGYPVjuzU29ZzZ+1NbpsB84aFbJMRQ1DxDkgl58bk34YTj038RLyq
	 Tcxa9xlGZ6bT6oSrm5lcoC/yaFZS73EOgbJtACHOAurI5pO05/KOZBCIEwsdFcAJMhINJ
	 wPHxvhQKtGTE0KtjFF2bSgihuxetGh5sopAuciJ+WahT3CRBd9zi/T0kFGW/9y8kI5eQC
	 OhBqw18F89yNvE5zfaAGXb7VwPAR+czXFwZf0PRRItq4H7frClf5kidY5mqPcCtIbrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qfS/UZ7i";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3433B606A334
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 22:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3433B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfS/UZ7i
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so2441385e9.3
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 14:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335860; x=1796940660; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PMREX0Vl3if8rEHO6vxL+kSFa7QGANGy9LfISrRsixQ=;
        b=qfS/UZ7i9vFODKc3g0jF/ysZ7CyA7LXzI5eb8h+gVtd6TD03nsL94YezcoZYPDQ9zo
         TWiZgL6LoQYuz6DX0sFPfDMeVDwAIR9XI+QqUef6Va8tx1cIx5SlArAWai/pEV4GH2ql
         e1Oi0pRqEjq8k2mB4qZx6Cjj00YyPdQ/r9yqa4325/9t1hG7mhz6La+cfzf6TE2r4Kgv
         ss9QZGNtOgkPtk2plslO2BNLnOtNYvM9aengne7tZTgUg7peebC1pno2si4livPnnI34
         +ZVhaMVqMRboTcvl10MX7dA6Sq1fV8I6qe2eaB9asVBrRZVhC5MhBmBIfAKTbOJYAM0b
         BQcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335860; x=1796940660;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PMREX0Vl3if8rEHO6vxL+kSFa7QGANGy9LfISrRsixQ=;
        b=Vu4v/bUIdAieAqtBo31/mH8W8X9C/LAxxrpGlS85vhDiAbnw0Yt5AG90wPKc7QzmQQ
         Y4yegOSuGk5ddxxHzYIeDX/z7BaPuwPY4r0vux3IdCyE+7lpym0uFc8rwFUIz+DKFwxS
         AEFcBx0XIjnYTU/yXh5V/0YmZcVEw0OTpR7uszC7nLXRhoHLlb/vS6f0DCzeHJN9rA7P
         LnQDTu/jKse25RG/qg9x2y6e2ElJgyMYYGrpeHokm4nTxX5RlZMqV/Q0BIuBrFR8RGWd
         dM/RKxuPcx6jgW8DBYqYeIdp1Bkc9o1Hz3rvf+dB3JD/mffTBN3XhEQ+70jhk0IEOmrL
         qlow==
X-Forwarded-Encrypted: i=1; AL+hErGqkzj+RlFi3jeO3TH4VmPilcm7X6KK0lsTpUkov9goZzJARet4KMpMe9GKdK1I0wd2KG17Vt6adHs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JPsXiGzuovt9p1ZbbcNri0cNpTezYDIkz2TbRwejbhnEnZeva
	hfcI/G9CGRRnwSIO4YS/ML8ZubN8Ak6OjD8CDyRgHFk2v2uaRRxfmKzv
X-Gm-Gg: AZFdTZdiRDDXlLYgBxzwkFRLMYEf6q8aL9rCEJuHGsK6iDGiRbeghBVCL/fp0qj8oE+
	LaaTq+V8k4fSMfG16QIa5Wqhkt6CgFV9F1bAbzT666TPcyjx1Rr+RtHOrL4XMNo+pYxAPahM96c
	XnYjEE/qnUDHTXBqicq+6YyH2TBNnd8gv68w0GBZB4TX/uGsoNBdvFyjm2ypE6iiOY5NeEnw+EP
	DIXhgp1zWFTXeozX4tkYQ4/OnvP9n+qewUSK3QE+y+1vJ0PiQloN1g7otV0t4oyTeD1MyumJSq3
	+iI1WLNWD/xdeMpOXA05IcN899jmCLDmBx8R/iY3Yanaf4Admh/7qq+2aUezrRzVYtwSJbrR9/z
	txTkelSrcthAd63BbQ72j82GAHEFmLb3o0KzotONdglKj5ooWZSaPbBUg0xdxlXm35yhhAFzZdw
	qhGro330XJfl/lHAz335GzQzyWB1W8yQJdhsMlqBCOUdkqFCF8Vhwhe5whlxEsC+HLqr2TbkXEN
	3AqyW8FwHR+Rh1QL2MSkFyRlZxCNHtqJXGsdwR+HYK1ozecEi1AfwPORw69CyFopsCs9h+bx0gi
	uumg5wWWSwFpk7lYjkSTuD2QKg==
X-Received: by 2002:a05:600c:848a:b0:4bb:60ba:49e0 with SMTP id 5b1f17b1804b1-4bbeb8ec624mr217625e9.26.1796335860344;
        Thu, 03 Dec 2026 14:11:00 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6c3452sm704505e9.3.2026.12.03.14.10.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:10:59 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=37a1d43f6af88c190cf7299d4d6f631aff905d04f94c555e1c48cb0c041f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 03 Dec 2026 23:10:58 +0100
Message-Id: <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in
 ntfs_fileattr_get/set()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-7-koray.fra@gmail.com>
 <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com>
In-Reply-To: <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com>

--37a1d43f6af88c190cf7299d4d6f631aff905d04f94c555e1c48cb0c041f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 5:55 PM CET, Amir Goldstein wrote:
> On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> Add support for the new fileattr API with masks in ntfs_fileattr_get()
>> and ntfs_fileattr_set().
>>
>> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
>> helper and use it in place of the previous checks in ntfs_fileattr_set()=
.
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++-----------------
>>  include/linux/fileattr.h | 31 +++++++++++++++++
>>  2 files changed, 72 insertions(+), 31 deletions(-)
>>
>> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
>> index ca088e7d636b..44c025c7280a 100644
>> --- a/fs/ntfs/file.c
>> +++ b/fs/ntfs/file.c
>> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file=
 *filp)
>>         return 0;
>>  }
>>
>> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
>> +                       FS_XFLAG_CASEFOLD)
>> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
>
> I think you may have misunderstood or missed my comments about introducin=
g those
> in the prep patch, or maybe I missed your answer, so I will repeat it her=
e.
> Include the above and below in the prep patch...

Ah, yeah, completely forgot about that.

> #define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)
>
>> +
>>  /*
>>   * ntfs_fileattr_get - inode_operations::fileattr_get
>>   * @dentry: dentry to report the flags of
>> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct =
file_kattr *fa)
>>                 xflags |=3D FS_XFLAG_CASEFOLD;
>>
>>         fileattr_fill_xflags(fa, xflags);
>> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
>> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
>> +       fa->has_masks =3D true;
>>         return 0;
>>  }
>>
>> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idma=
p, struct dentry *dentry,
>>  {
>>         struct inode *vi =3D d_inode(dentry);
>>         struct ntfs_inode *ni =3D NTFS_I(vi);
>> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_=
NODUMP |
>> -                     FS_XFLAG_NOATIME;
>> -       u32 readonly =3D 0;
>> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>> -       unsigned int new_fl =3D 0;
>> -       bool forced_immutable;
>> +       u32 linuxflags =3D ni->linuxflags;
>> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
>> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
>> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
>> +       bool forced_immutable =3D false;
>>         int err;
>>
>>         err =3D ntfs_emergency_state(ni->vol);
>>         if (err)
>>                 return err;
>>
>> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>> -               return -EOPNOTSUPP;
>> -
>> -       /* chattr passes the unchanged read-only flags back to us too. *=
/
>> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
>> -               readonly |=3D FS_XFLAG_COMPR;
>> -       if (NInoEncrypted(ni))
>> -               readonly |=3D FS_XFLAG_ENCRYPT;
>> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT))
>> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO_X=
FLAGS))
>
> If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds?

Personally I find it fine lmao, but I can see what you mean.

> Why not has_unsupported_?

I did it with has_unsupported_ originally, but
fileattr_has_unsupported_fsx_masks() is a bit too long and I'd have had
to put the ntfs arguments in a new line and I didn't like that for a new
function introduced by us lol.

        if (fileattr_has_unsupported_fsx_masks(fa, NTFS_RW_XFLAGS | NTFS_RO=
_XFLAGS)

is more than 80 chars and

        if (fileattr_has_unsupported_fsx_masks(fa,
                                               NTFS_RW_XFLAGS | NTFS_RO_XFL=
AGS)

is pretty ugly IMO.

(this could also be done, but eh, still not the best:

        if (fileattr_has_unsupported_fsx_masks(fa,
                                               NTFS_RW_XFLAGS |
                                               NTFS_RO_XFLAGS)

)


> Also if you use the fileattr_has_unsupported_fsx_flags() (see below)
> in prep patch,
> this patch becomes:
>
> -        if (fileattr_has_unsupported_fsx_flags(fa, NTFS_XFLAGS)
> +       if (fileattr_has_unsupported_fsx_masks(fa, NTFS_RW_XFLAGS,
> NTFS_RO_XFLAGS))
>
> Do you see what I mean?
>
>>                 return -EOPNOTSUPP;
>> -       allowed |=3D readonly;
>>
>> -       /* Case folding is a read-only, mount-wide property. */
>> -       if (!NVolCaseSensitive(ni->vol))
>> -               allowed |=3D FS_XFLAG_CASEFOLD;
>> -       if (fa->fsx_xflags & ~allowed)
>> -               return -EOPNOTSUPP;
>> -
>> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
>> -       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
>> -               return -EPERM;
>> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
>> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
>> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_imm=
utable)
>> +                       return -EPERM;
>>
>> +               mask_fl |=3D S_IMMUTABLE;
>> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
>> +       }
>>         if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>>                 new_fl |=3D S_IMMUTABLE;
>>                 /* Do not persist an immutable bit derived from the moun=
t. */
>>                 if (!forced_immutable ||
>>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
>> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
>> +                       new_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
>> +       }
>> +
>> +       if (rw_user_mask & FS_XFLAG_APPEND) {
>> +               mask_fl |=3D S_APPEND;
>> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>>         }
>>         if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>>                 new_fl |=3D S_APPEND;
>> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>> +               new_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>>         }
>> +
>> +       if (rw_user_mask & FS_XFLAG_NODUMP)
>> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>>         if (fa->fsx_xflags & FS_XFLAG_NODUMP)
>> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>> +
>> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
>> +               mask_fl |=3D S_NOATIME;
>> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>> +       }
>>         if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>>                 new_fl |=3D S_NOATIME;
>> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>>         }
>>
>>         mutex_lock(&ni->mrec_lock);
>> -       err =3D ntfs_ea_set_linuxflags(vi, linuxflags);
>> +       new_linuxflags |=3D linuxflags & ~mask_linuxflags;
>> +       err =3D ntfs_ea_set_linuxflags(vi, new_linuxflags);
>>         mutex_unlock(&ni->mrec_lock);
>>         if (err)
>>                 return err;
>>
>> -       inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
>> +       inode_set_flags(vi, new_fl, mask_fl);
>>         inode_set_ctime_current(vi);
>>         mark_inode_dirty(vi);
>>         return 0;
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index 898511c04f3f..2f9b9fed1600 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -95,6 +95,37 @@ int copy_fsxattr_to_user(const struct file_kattr *fa,=
 struct fsxattr __user *ufa
>>  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
>>  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
>>
>
> This would be the helper introduced in prep patch:
> (document that it is used from set methods of fs that support setting
> fsx flags but do not support masks)
>
> static inline bool fileattr_has_unsupported_fsx_flags(const struct
> file_kattr *fa,
>                                                       u32 supported)
> {
>         if (fa->fsx_xflags & ~supported)
>                 return true;
>         if (fa->fsx_extsize &&
>             !(supported & (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)))
>                 return true;
>         if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
>                 return true;
>         if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
>                 return true;
>         return false;
> }
>
>> +static inline bool fileattr_has_invalid_fsx_masks(const struct file_kat=
tr *fa,
>> +                                                 const u32 allowed_rw,
>> +                                                 const u32 allowed_ro)
>
> This should be fileattr_has_unsupported_fsx_masks()
> and document it would typically be used as a gate in
> filesystem set methods which support the masks in set.
>
>> +{
>> +       const u32 allowed_all =3D allowed_rw | allowed_ro;
>> +
>> +       if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
>> +               return true;
>> +
>> +       if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) & ~fa->fsx_xflags=
_rw_mask))
>> +               return true;
>> +
>> +       if (fa->fsx_xflags_rw_mask & ~allowed_rw)
>> +               return true;
>> +
>
>         return fileattr_has_unsupported_fsx_flags(fa, allowed_rw | allowe=
d_ro);

Oh, right, I didn't think of having both helpers, that is indeed
cleaner.

> }
>
> Do you see what I mean?

Yes (comment on Patch 5 for the reason).

Thanks,
koraynilay

> Thanks,
> Amir.



--37a1d43f6af88c190cf7299d4d6f631aff905d04f94c555e1c48cb0c041f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxHo8gAKCRDmj22qf5IG
XIyrAPwK8lMorb9OLY9ANhsaBxkQdL73hlYnozqQOF2jem6IjgD9E8LtBMkfqB+I
q0RfPnRFzaqmNYvMSi4Y6Ez4zOemsQ0=
=Q5sH
-----END PGP SIGNATURE-----

--37a1d43f6af88c190cf7299d4d6f631aff905d04f94c555e1c48cb0c041f--
