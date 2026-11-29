Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795988651;
	b=OMUkFo/8sBmnoMdI9/Tuyja+dqxZcdJ4RY6w2OlZ2DcLyrouCA3DwDJgI3Wrh8Ya/7Bw
	 fYUiOD0NKIKhDOVbFByDvVeNPQ25qB/3noeez6AdyiFhF++bwz8CrJiiRAbxsjyT2esQq
	 F2/KVVfnyEeFvSnezQRqNbuaYXjCP8gIOMHIE3VXYkYhZEJAOVIdHqb8sInGglfWFMsWi
	 72PqZ5hwQxWIVFQXfDJje8WMCEcQwLN/XjYAr8SeeDr2MJhHzltuOstp2ps8LDras1WLP
	 N5pKDGLRXFYTp4lJA1tZYK37OFXVKGNlAPRCzA7iIXkByZ+o6F69SSi7HrE4FNJbVdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795988651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=r+JwNtCcwg3QxWSddApwl+nmJdDVgYBeiDLoim3EX1w=;
	b=nP7Oh9d6aL6wNmrHVo/hjOtBmsKuAyA7v0zxSUfQg9LyUJh9TkpuGvYgi/GYHsZ9/Rix
	 A0VpCfm+uBfXnV7EV7iB+Wq+I7GUxgWNfXN5sdUROoWRxOXJBabaSNwR8V3FCDp0VhL1e
	 u8FusJp+hUWM+t68Dqcr/A3p1trzEBAT4X1+Z1fu9jKYpLe9s9qm1dE8M563exj4cWsIg
	 hhsJ0+1nZCAvPWnwBgYUHh1xNUo3EA4clQasRpwgWJqfYzs6GTLsMKcTPqsmX2qBNnZwA
	 BELW4aX6eIkgOwAEGsUOHCw6G4jDOuANJ2iPvc5uKdbxjXbvWKCiP2Ra9w4KvovZRVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRTpCgaN;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE68606A329
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 21:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE68606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRTpCgaN
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7071234f8f.0
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 13:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795988648; x=1796593448; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r+JwNtCcwg3QxWSddApwl+nmJdDVgYBeiDLoim3EX1w=;
        b=eRTpCgaNdUGLjAdq5EV2x5CBs4nz80aGqM7pOZmQ2zmWVrF04jn4qo2vb5j10Q2MwN
         bbVCdDzjTnLw13mYzJ1z7r6nW2V1Vh+7MmhGAQVg526+13KH5eZdAzpUCLbENBCbfiyy
         Kw6+B7Pi3fmI0o7sMh4wfKSJ7xje5SU4tAktny6wlacOD2eAkFvKvd8/g54W5ebGetax
         62qkpddF85VbmH8Fz0eq/bgZDszWowIEh6eLhU3V5Fx5f+VI/LtngEU22jDb/lwnjCkv
         /BoVh4EN+0v2LGvh9Bp73kiXFzsRUDbf8LEHo7Y3UOGVkti6ffrbUqTWeW4GV8VW0h37
         xLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795988648; x=1796593448;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r+JwNtCcwg3QxWSddApwl+nmJdDVgYBeiDLoim3EX1w=;
        b=k0qrRaNOLj1n/PNXRBplGJT23lGRlonUUoK0lcF5rw/y2r/TM1u1dqr3QSbFYsPGTM
         Og/qUXCun5NtRGLZazgWYzQJOWbjJ31pUGO+EbX7mZLwT4jOCFTaGn6H8PmeBl6XWxw4
         ZAsSQA425yjpj6bYFfb9YRS6xnOhgZDkAZ4tTu0nzZI2QG3H/7mL3sKkRTobSriksKYH
         U6FWzPpDQsenfAcMIgD8xvwA4BMwSOXjCf791o/tTnfOZ0jpBe5t7xToq/ugrGj2Jcz4
         20DAYzJYyFkMpnt7EZgx3woYjI6JcIVX4ih4ZChJNY3XRaEDexpXGw90UUf8C6jxa4WE
         a7SA==
X-Forwarded-Encrypted: i=1; AL+hErFwYbL2Kbm2tPhUS8fZE0chfAhADUIDtIodgT3Sl7g363p7ZQIxHVrEDtLegus1xOIXVdxAvIQ2xMY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PlZCA7kb4pAv/PBqA5Si61SnREiIiv0tXJGr5yYkp4lYtD0Zm
	tI2NHVwuCqIWAl7FBxSQw7O/C+gY85wOe2m4HJQTQvbDElif03YvrT32
X-Gm-Gg: AZFdTZdy3QvmHlHKUvSUchFS2ZTvv1MbBHhgJIrgr6ldhDPtToF2skZDYE0dZct7KzQ
	PNqlALFzlTRT0KFzeMs36o5aS0HOVcBHW7IxXMIa2PnO1QqKkQj90nmluhbzK/bVcnB9Tbfs3Id
	NM0HY4MvODSMfNnt2KZpaTtE/Xz/cvDWXyfRf5G9rGu7GNcvYLWP3htZDi/WUI94oGopGVa84c7
	QofAQAFVVWCfl3XCiqCpWb3ZeF0IStzWrxxtf/MnSXAtYrpMENKtpZxGGVR4npZQ2Yq87sL2ES+
	ewZJHkb5dqIEBMm6qGiaxT2rJeGIPD4PgevvtBSsOUJwuzRspMTZWJwPQoOxapStQSZEruK1TZg
	gp5sD6D7aPzZXILIjAjK/C5S+RfLA/s7qji1wqtUBCufois/limGA5H4SyPjC81M3QJgxa1rja4
	hQZsGBcc069YC3TlU4ce++0SbH1kQshwmgTswIpu0KJ4U6xE4VkEfr4uIFGcQiovTTgZBhIz1Dd
	4HFESbEfm48zHn6z8ZkBZXJgoZ+9ZOfg/BPvG77G4aSKGy+JtjZBmhfl87qpfgDgs69BVBnJKb/
	dNvoCsxn5SKMLHcBR8NA8zUssA==
X-Received: by 2002:a05:600c:46d3:b0:4a3:12fb:1ee7 with SMTP id 5b1f17b1804b1-4bb88812c9dmr651499715e9.25.1795988648007;
        Sun, 29 Nov 2026 13:44:08 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm944225935e9.12.2026.11.29.13.44.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 13:44:07 -0800 (PST)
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
 boundary=e01bc58a7f2d6a4d339c7a53f98549d89b59c7d0ff05f945a99f4ae2346f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 22:44:02 +0100
Message-Id: <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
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
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
In-Reply-To: <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>

--e01bc58a7f2d6a4d339c7a53f98549d89b59c7d0ff05f945a99f4ae2346f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Nov 29, 2026 at 3:23 PM CET, Amir Goldstein wrote:
> On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> Add read-write and read-only masks to the fileattr API to let
>> filesystems advertise their support for specific xflags, like
>> statx.stx_attributes_mask, and to let userspace specify only which
>> xflags it wants to change without needing a RMW cycle.
>>
>> The masks have the following semantics:
>> - read-write mask:
>>   * for filesystems: advertise which xflags they support changing
>>   * for userspace:   specify which xflags it wants to modify
>> - read-only mask:
>>   * for filesystems: advertise which xflags they support only reading
>>   * for userspace:   ignored
>>
>> And they should be filled according to the following:
>> - GET:
>>   each filesystem that wants to implement this new API fills the masks
>>   according to its supported read-write and read-only xflags,
>>   then:
>>   * for boolean xflags: it fills fsx_xflags with the current on-disk val=
ue;
>>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
>>     xflag value in the struct field;
>> - SET:
>>   userspace fills the rw_mask with the bits of the xflags it wants to
>>   change, then:
>>   * for boolean xflags: it provides the xflag value as a bit in fa_xflag=
s;
>>   * for value xflags: it sets the xflag bit to 1 in fa_xflags and then
>>     provides the value in the struct field; if the xflag bit is set to 0
>>     instead, this informs the kernel to unset/clear that value.
>>
>> To achieve this, add fa_xflags_rw_mask and fa_xflags_ro_mask to struct
>> file_attr, both __u64 to match fa_xflags' size, and bump
>> FILE_ATTR_SIZE_LATEST to FILE_ATTR_SIZE_VER1.
>>
>> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
>> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use masks,
>> otherwise normal RMW semantics are used.
>>
>> Add equivalent masks and a has_masks selector to struct file_kattr, set
>> according to AT_FILEATTR_MASKS, so we can know when a user of this API
>> (userspace or filesystem) supports them.
>>
>> If AT_FILEATTR_MASKS is not specified:
>> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip new
>>   xflags added in or after VER1, so older programs doing RMW don't pass
>>   them back on SET;
>> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
>>   fa_xflags_ro_mask is non-zero; if they're zero, convert the input as
>>   necessary for masks filesystem or do normal RMW for non-masks
>>   filesystems.
>>
>> If AT_FILEATTR_MASKS is specified:
>> - on GET: if the filesystem supports masks, they will be filled,
>>   otherwise they will be zero, either way return the full struct;
>> - on SET: with fa_xflags_rw_mask =3D 0, return early as a no-op after
>>   permission and support checks; if it's non-zero, convert the input as
>>   necessary for non-masks filesystems or pass the input directly to the
>>   filesystem if it supports masks.
>>
>> To make both non-masks and masks programs interact correctly with both
>> non-masks and masks filesystems, add:
>> - xflags_to_flags() / flags_to_xflags(): use fileattr_fill_*() to
>>   convert FS_XFLAG_* xflags to their FS_*_FL flag counterpart and
>>   vice-versa, returning only the converted bitmask;
>> - fileattr_set_mask_to_rmw() / fileattr_set_rmw_to_mask(): convert
>>   between non-masks read-modify-write API and masks API.
>>
>> Furthermore, add the missing FS_XFLAG_PROJID xflag, to allow userspace
>> to set the Project ID using file_[gs]etattr() by leveraging the new
>> masks. In order to prevent FS_IOC_FSSETXATTR from accepting
>> FS_XFLAG_PROJID, add FS_FILE_ATTR_XFLAGS_MASK (superset of
>> FS_XFLAGS_MASK) to support new xflags and use it to validate/clamp both
>> the {fa,fsx}_xflags fields and the masks.
>>
>> Finally, move FILE_ATTR_SIZE_* constants from the user-facing
>> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>>
>> Assisted-by: Gemini:3.8-flash Gemini:4-hydrogen antigravity-cli-1.5
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c             | 346 +++++++++++++++++++++++++++++++++----
>>  include/linux/fileattr.h   |  12 ++
>>  include/uapi/linux/fcntl.h |   6 +
>>  include/uapi/linux/fs.h    |   7 +-
>>  4 files changed, 332 insertions(+), 39 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 40d6518f1d8e..5d3834f4405b 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -74,6 +74,22 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 f=
lags)
>>  }
>>  EXPORT_SYMBOL(fileattr_fill_flags);
>>
>> +static u32 flags_to_xflags(u32 flags)
>> +{
>> +       struct file_kattr tmp =3D {};
>> +
>> +       fileattr_fill_flags(&tmp, flags);
>> +       return tmp.fsx_xflags;
>> +}
>> +
>> +static u32 xflags_to_flags(u32 xflags)
>> +{
>> +       struct file_kattr tmp =3D {};
>> +
>> +       fileattr_fill_xflags(&tmp, xflags);
>> +       return tmp.flags;
>> +}
>> +
>>  /**
>>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>>   * @dentry:    the object to retrieve from
>> @@ -95,20 +111,35 @@ int vfs_fileattr_get(struct dentry *dentry, struct =
file_kattr *fa)
>>         if (error)
>>                 return error;
>>
>> -       return inode->i_op->fileattr_get(dentry, fa);
>> +       error =3D inode->i_op->fileattr_get(dentry, fa);
>> +       if (error)
>> +               return error;
>> +
>> +       if (fa->has_masks) {
>> +               fa->fsx_xflags_rw_mask &=3D FS_FILE_ATTR_XFLAGS_MASK;
>> +               fa->fsx_xflags_ro_mask &=3D FS_FILE_ATTR_XFLAGS_MASK;
>> +       }
>> +       fa->fsx_xflags &=3D FS_FILE_ATTR_XFLAGS_MASK;
>> +
>> +       return 0;
>>  }
>>  EXPORT_SYMBOL(vfs_fileattr_get);
>>
>>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>>                                   struct file_attr *fattr)
>>  {
>> -       __u32 mask =3D FS_XFLAGS_MASK;
>> -
>>         memset(fattr, 0, sizeof(struct file_attr));
>> -       fattr->fa_xflags =3D fa->fsx_xflags & mask;
>> +       /* Pass the masks to userspace if underlying fs uses them. */
>> +       if (fa->has_masks) {
>> +               fattr->fa_xflags_rw_mask =3D fa->fsx_xflags_rw_mask;
>> +               fattr->fa_xflags_ro_mask =3D fa->fsx_xflags_ro_mask;
>> +       }
>> +       fattr->fa_xflags =3D fa->fsx_xflags;
>>         fattr->fa_extsize =3D fa->fsx_extsize;
>>         fattr->fa_nextents =3D fa->fsx_nextents;
>>         fattr->fa_projid =3D fa->fsx_projid;
>> +       if (fa->fsx_projid)
>> +               fattr->fa_xflags |=3D FS_XFLAG_PROJID;
>>         fattr->fa_cowextsize =3D fa->fsx_cowextsize;
>>  }
>>
>> @@ -141,15 +172,47 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>>                                  struct file_kattr *fa)
>>  {
>> -       __u64 mask =3D FS_XFLAGS_MASK;
>> +       u64 mask =3D fa->has_masks ? FS_FILE_ATTR_XFLAGS_MASK : FS_XFLAG=
S_MASK;
>>
>>         if (fattr->fa_xflags & ~mask)
>>                 return -EINVAL;
>>
>> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FS_XFLAG_RDONLY_MAS=
K);
>> -       fa->fsx_extsize =3D fattr->fa_extsize;
>> -       fa->fsx_projid =3D fattr->fa_projid;
>> -       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>> +       if (fa->has_masks) {
>> +               u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
>> +
>> +               if (rw_user_mask & ~FS_FILE_ATTR_XFLAGS_MASK)
>> +                       return -EINVAL;
>> +
>> +               /*
>> +                * Pass xflags clamped to the rw_mask, so the rest of th=
e code
>> +                * can assume that if a flag is not in fsx_xflags, it is=
n't
>> +                * being changed.
>> +                */
>> +               fileattr_fill_xflags(fa, fattr->fa_xflags & rw_user_mask=
);
>> +               fa->fsx_xflags_rw_mask =3D rw_user_mask;
>> +
>> +               /* As per the comment above, no need to check rw_mask. *=
/
>> +               if (fa->fsx_xflags & (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZI=
NHERIT))
>> +                       fa->fsx_extsize =3D fattr->fa_extsize;
>> +               else
>> +                       fa->fsx_extsize =3D 0;
>> +
>> +               if (fa->fsx_xflags & FS_XFLAG_PROJID)
>> +                       fa->fsx_projid =3D fattr->fa_projid;
>> +               else
>> +                       fa->fsx_projid =3D 0;
>> +
>> +               if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
>> +                       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>> +               else
>> +                       fa->fsx_cowextsize =3D 0;
>> +       } else {
>> +               fileattr_fill_xflags(fa,
>> +                                    fattr->fa_xflags & ~FS_XFLAG_RDONLY=
_MASK);
>> +               fa->fsx_extsize =3D fattr->fa_extsize;
>> +               fa->fsx_projid =3D fattr->fa_projid;
>> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>> +       }
>>
>>         return 0;
>>  }
>> @@ -175,6 +238,178 @@ static int copy_fsxattr_from_user(struct file_katt=
r *fa,
>>         return 0;
>>  }
>>
>> +/*
>> + * Convert RMW input format without masks, coming from userspace, to in=
put
>> + * format with masks, for filesystems that already support masks.
>> + */
>
> Sorry I am not fond of this terminology as well
> It's not like the new API cannot be used RMW style.
> I suggest to stick with plain boring converter names like
> fileattr_set_v0_to_v1() similar to FS_XFLAGS_VER[01]_MASK
> comment below.

I really don't like v0_to_v1 or similar, because it's not informative on
what it's doing IMO.

> It's not like the new API cannot be used RMW style.

If the new API is used RMW style, it will still have masks tho, so if
userspace does a read-modify-write cycle using masks, the semantics of
the action would change from "I read the old file, I'll change only what
I want, then I'll persist the changes" to "I read the old file; now I
want to write all the flags and each needs to have this value".

In my mind at least.

>> +static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
>> +                                   const struct file_kattr *old_ma)
>> +{
>> +       u32 changed =3D 0;
>> +       u32 new_rw_mask =3D 0;
>> +       u32 new_xflags =3D 0;
>> +
>> +       if (fa->flags_valid) {
>> +               /*
>> +                * Assume that if the filesystem supports masks it suppo=
rts its
>> +                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_=
rw_mask.
>> +                */
>> +               changed =3D fa->flags ^ old_ma->flags;
>> +               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mas=
k))
>> +                       return -EOPNOTSUPP;
>> +
>> +               changed =3D flags_to_xflags(changed);
>> +       } else { /* if (fa->fsx_valid) */
>> +               changed =3D fa->fsx_xflags ^ old_ma->fsx_xflags;
>> +               changed &=3D FS_XFLAGS_MASK & ~FS_XFLAG_RDONLY_MASK;
>> +       }
>> +
>> +       new_xflags =3D fa->fsx_xflags;
>> +
>> +       new_rw_mask =3D changed;
>> +
>> +       if (fa->fsx_valid) {
>> +               if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
>> +                       new_rw_mask |=3D new_xflags &
>> +                               (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERI=
T);
>> +
>> +               if (fa->fsx_projid !=3D old_ma->fsx_projid) {
>> +                       new_rw_mask |=3D FS_XFLAG_PROJID;
>> +                       if (fa->fsx_projid > 0)
>> +                               new_xflags |=3D FS_XFLAG_PROJID;
>> +               }
>> +
>> +               if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
>> +                   fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
>> +                       new_rw_mask |=3D FS_XFLAG_COWEXTSIZE;
>> +       }
>> +
>> +       /* Make sure we're only setting the wanted bits. */
>> +       new_xflags &=3D new_rw_mask;
>> +
>> +       /* Mask aware filesystems shouldn't use fa->flags, but just to b=
e sure. */
>> +       fa->flags =3D xflags_to_flags(new_xflags);
>> +
>> +       fa->fsx_xflags =3D new_xflags;
>> +       fa->fsx_xflags_rw_mask =3D new_rw_mask;
>> +       fa->has_masks =3D true;
>> +
>> +       fa->fsx_valid =3D true;
>> +       fa->flags_valid =3D false;
>> +
>> +       return 0;
>> +}
>> +
>> +/*
>> + * Convert input format with masks, coming from userspace, to RMW input=
 format
>> + * without masks, for filesystems that don't support masks yet.
>> + */
>> +static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
>> +                                   const struct file_kattr *old_ma)
>> +{
>> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
>> +       u32 new_xflags =3D fa->fsx_xflags;
>> +       u32 new_flags =3D 0;
>> +       u32 tmp_xflag =3D 0;
>> +
>> +       /*
>> +        * Project ID was already supported before masks, but FS_XFLAG_P=
ROJID
>> +        * didn't exist, so allow it explicitly.
>> +        */
>> +       if (rw_user_mask &
>> +           ~((FS_XFLAGS_MASK & ~FS_XFLAG_RDONLY_MASK) | FS_XFLAG_PROJID=
))
>> +               return -EOPNOTSUPP;
>> +
>> +       /* Do RMW. */
>> +       new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
>> +
>> +       /* RMW filesystems expect to not have any globally read-only fla=
g. */
>> +       new_xflags &=3D ~FS_XFLAG_RDONLY_MASK;
>> +
>> +       new_flags =3D xflags_to_flags(new_xflags);
>> +       new_flags |=3D old_ma->flags & ~FS_COMMON_FL;
>> +
>> +       tmp_xflag =3D FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT;
>> +       /* User didn't turn on any flag for extsize. */
>> +       if (!(fa->fsx_xflags & tmp_xflag)) {
>> +               if ((rw_user_mask & tmp_xflag) && !(new_xflags & tmp_xfl=
ag)) {
>> +                       /*
>> +                        * If the user wants to clear one of them and ne=
ither
>> +                        * is set after the RMW above, clear fsx_extsize=
.
>> +                        */
>> +                       fa->fsx_extsize =3D 0;
>> +               } else {
>> +                       /*
>> +                        * If the user doesn't want to clear either of t=
hem OR
>> +                        * the other flag is still set after RMW, preser=
ve the
>> +                        * old value.
>> +                        */
>> +                       fa->fsx_extsize =3D old_ma->fsx_extsize;
>> +               }
>> +       }
>> +
>> +       tmp_xflag =3D FS_XFLAG_PROJID;
>> +       if (!(rw_user_mask & tmp_xflag))
>> +               fa->fsx_projid =3D old_ma->fsx_projid;
>> +       else if (!(fa->fsx_xflags & tmp_xflag))
>> +               fa->fsx_projid =3D 0;
>> +       /* Strip PROJID now that we've used it, old format doesn't have =
it. */
>> +       new_xflags &=3D ~FS_XFLAG_PROJID;
>> +
>> +       tmp_xflag =3D FS_XFLAG_COWEXTSIZE;
>> +       if (!(rw_user_mask & tmp_xflag))
>> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>> +       else if (!(new_xflags & tmp_xflag))
>> +               fa->fsx_cowextsize =3D 0;
>> +
>> +       fa->flags =3D new_flags;
>> +       fa->fsx_xflags =3D new_xflags;
>> +       fa->fsx_xflags_rw_mask =3D 0;
>> +       fa->has_masks =3D false;
>> +
>> +       fa->fsx_valid =3D true;
>> +       fa->flags_valid =3D false;
>> +
>> +       return 0;
>> +}
>> +
>> +/*
>> + * Handle converting between RMW and masks formats based on userspace a=
nd
>> + * filesystem support.
>> + * Preserve unchanged bits from old_ma.
>> + */
>> +static int fileattr_set_convert(struct file_kattr *fa,
>> +                               const struct file_kattr *old_ma)
>> +{
>> +       if (fa->has_masks) {
>> +               if (!old_ma->has_masks)
>> +                       return fileattr_set_mask_to_rmw(fa, old_ma);
>> +
>> +               /* Both have masks, pass the request through. */
>> +               return 0;
>
> This is where the single has_masks bites twice.
>
> fa->has_masks is supposed to mean "caller specified AT_FILEATTR_MASKS",
> but for in-kernel get+modify+set callers (ovl_copy_fileattr(),
> ksmbd_vfs_set_compression()) it was set by vfs_fileattr_get() of a fs
> that reports masks, so their legacy requests are passed through as
> masked requests instead of going through rmw_to_mask().
>
> For ksmbd over ntfs, FS_COMPR_FL is not in the rw mask, so it is
> silently ignored instead of failing with -EOPNOTSUPP as ksmbd expects.
>
> old_ma->has_masks is used as "fs accepts masks in set", but it really
> means "fs reports masks in get", which is the problem Lauri reported
> for ocfs2.
>
> As I wrote in reply to Lauri, these should be three different
> properties:
> - caller has specified masks (AT_FILEATTR_MASKS =3D> has_masks)
> - fs reported masks in get (masks_valid?)
> - fs can accept masks in set (accepts_masks?)
>
> That last hint is the one that would help Lauri's case and read-only
> btime and it remains vfs internal, not exposed to userspace for now.
>
> Note that, as you have seen for yourself in the FUSE bug that you
> fixed, overloading the _valid hints for both directions was a source
> of bugs. If the _valid hints were split into hints from the caller and
> hints from the filesystem, things might have been less confusing
> (but you don't need to change that now).

I thought about this for the past few hours.

For the 2nd field, I chose use_masks:

  bool	has_masks:1;    /* struct has valid masks (get, only out) */
  bool	use_masks:1;    /* equivalent to AT_FILEATTR_MASKS but for
                           in-kernel calls (set, only in) */

(current WIP diff [1])

While I don't like much having a 3rd flag for SETFLAGS (hence my comment
above the EOPNOTSUPP return), I gave a quick look at ocfs2's code, and I
can see how it could be not so trivial to switch to xflags (especially
the testing), so I can convince myself it's fine if it's a temporary
field before this is finished:
> The long term goal is for all fs methods to be converted to deal only
> with the canonical masked format, so they don't need to carry legacy
> code and all conversions will be done in the vfs.  A fs should accept
> masks in set only when all its writable flags can be expressed with xflag=
s,
> which may require adding new xflags first (e.g. DIRSYNC).
(Which means it will become a permanent field, but anyway)


>> +       }
>> +
>> +       if (old_ma->has_masks)
>> +               return fileattr_set_rmw_to_mask(fa, old_ma);
>> +
>> +       fa->fsx_xflags_rw_mask =3D 0;
>> +
>> +       /* Initialize missing bits from old_ma. */
>> +       if (fa->flags_valid) {
>> +               /* FS_IOC_SETFLAGS */
>> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FS_XFLAG_COMMO=
N;
>> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
>> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
>> +               fa->fsx_projid =3D old_ma->fsx_projid;
>> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>> +       } else {
>> +               /* FS_IOC_FSSETXATTR or file_setattr without AT_FILEATTR=
_MASKS */
>> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
>> +       }
>> +
>> +       return 0;
>> +}
>> +
>>  /*
>>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values a=
nd reject
>>   * any invalid configurations.
>> @@ -185,17 +420,27 @@ static int fileattr_set_prepare(struct inode *inod=
e,
>>                               const struct file_kattr *old_ma,
>>                               struct file_kattr *fa)
>>  {
>> +       u32 rw_user_mask =3D fa->has_masks ?
>> +                          fa->fsx_xflags_rw_mask : FS_FILE_ATTR_XFLAGS_=
MASK;
>> +       u32 changed =3D 0;
>>         int err;
>>
>> +       if (fa->has_masks && (rw_user_mask & ~old_ma->fsx_xflags_rw_mask=
))
>> +               return -EOPNOTSUPP;
>> +
>> +       changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & rw_user_mask=
;
>> +
>>         /*
>>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>>          * the relevant capability.
>>          */
>> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_F=
L) &&
>> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>>             !capable(CAP_LINUX_IMMUTABLE))
>>                 return -EPERM;
>>
>> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags=
);
>> +       err =3D fscrypt_prepare_setflags(inode,
>> +                                      xflags_to_flags(old_ma->fsx_xflag=
s),
>> +                                      xflags_to_flags(fa->fsx_xflags));
>>         if (err)
>>                 return err;
>>
>> @@ -204,21 +449,21 @@ static int fileattr_set_prepare(struct inode *inod=
e,
>>          * namespace. Enforce that restriction only if we are trying to =
change
>>          * the quota ID state. Everything else is allowed in user namesp=
aces.
>>          */
>> -       if (current_user_ns() !=3D &init_user_ns) {
>> -               if (old_ma->fsx_projid !=3D fa->fsx_projid)
>> -                       return -EINVAL;
>> -               if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
>> -                               FS_XFLAG_PROJINHERIT)
>> +       if ((rw_user_mask & FS_XFLAG_PROJID) &&
>> +           old_ma->fsx_projid !=3D fa->fsx_projid) {
>> +               /* Caller is not allowed to change the project ID. */
>> +               if (current_user_ns() !=3D &init_user_ns)
>>                         return -EINVAL;
>> -       } else {
>>                 /*
>>                  * Caller is allowed to change the project ID. If it is =
being
>>                  * changed, make sure that the new value is valid.
>>                  */
>> -               if (old_ma->fsx_projid !=3D fa->fsx_projid &&
>> -                   !projid_valid(make_kprojid(&init_user_ns, fa->fsx_pr=
ojid)))
>> +               if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_pr=
ojid)))
>>                         return -EINVAL;
>>         }
>> +       if ((changed & FS_XFLAG_PROJINHERIT) &&
>> +           current_user_ns() !=3D &init_user_ns)
>> +               return -EINVAL;
>>
>>         /* Check extent size hints. */
>>         if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mod=
e))
>> @@ -250,6 +495,13 @@ static int fileattr_set_prepare(struct inode *inode=
,
>>                 fa->fsx_xflags &=3D ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZI=
NHERIT);
>>         if (fa->fsx_cowextsize =3D=3D 0)
>>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
>> +       /*
>> +        * No need for projid here, because
>> +        *  (xflags & PROJID) && (rw_user_mask & PROJID) && fsx_projid =
=3D=3D 0
>> +        * should give the same result as
>> +        * !(xflags & PROJID) && (rw_user_mask & PROJID) && fsx_projid >=
=3D 0.
>> +        * but it depends on how each filesystem wants to implement it.
>> +        */
>>
>>         return 0;
>>  }
>> @@ -283,21 +535,17 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>>         if (!inode_owner_or_capable(idmap, inode))
>>                 return -EPERM;
>>
>> +       if (fa->has_masks && !fa->fsx_xflags_rw_mask)
>> +               return 0;
>> +
>
> I understand the logic behind zero rw_mask means do nothing,
> but it looks to me like setting a trap for programs that read from
> old fs (zero rw_mask) and set the same fa blob to new fs.
>
> It is a variant of the caution clause in your patch 5 doc.
>
> IMO, AT_FILEATTR_MASKS should treat zero rw_masks as EINVAL.

Yeah, that is probably better in the end.

> Alternatively, I hate to change everything again, but maybe we made
> a bad choice with AT_FILEATTR_MASKS, because using
> FS_XFLAG_HASMASKS may have been better for all the
> backup/sync cases?
> I leave it up to you if you want to explore this alley.

Eh, unless I missed something, when I was thinking about using
FS_XFLAG_HASMASKS, either we use it like AT_FILEATTR_MASKS rn and strip
it before calling vfs_fileattr_g/set, so it wouldn't make sense even
adding it vs keeping AT_FILEATTR_MASKS, or we use it instead of
has_masks, but since it would be in fa/fsx_xflags, it would then be a
nightmare to do operations/checks on the actual flags, since the
FS_XFLAG_HASMASKS bit would alway be one (when using masks).

So I think it's fine to just return -EINVAL on 0 rw_mask, the only use
case I can think of where using 0 as rw_mask would make sense is probing
the fs for support/permissions.

>
>>         inode_lock(inode);
>>         err =3D vfs_fileattr_get(dentry, &old_ma);
>>         if (err)
>>                 goto out;
>>
>> -       /* initialize missing bits from old_ma */
>
> Is this comment not still relevant in this context after get of old_ma?

Yes, but I think it's better to keep it on above the same if (which is
why I copied it to set_convert along with the if).

>> -       if (fa->flags_valid) {
>> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON=
;
>> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
>> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
>> -               fa->fsx_projid =3D old_ma.fsx_projid;
>> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
>> -       } else {
>> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>> -       }
>> +       err =3D fileattr_set_convert(fa, &old_ma);
>> +       if (err)
>> +               goto out;
>>
>>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>>         if (err)
>> @@ -390,7 +638,8 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST=
);
>>
>> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
>> +       if ((at_flags &
>> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS))=
 !=3D 0)
>>                 return -EINVAL;
>>
>>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
>> @@ -399,7 +648,10 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char =
__user *, filename,
>>         if (usize > PAGE_SIZE)
>>                 return -E2BIG;
>>
>> -       if (usize < FILE_ATTR_SIZE_VER0)
>> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER=
1)
>> +               return -EINVAL;
>> +
>> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER=
1)
>>                 return -EINVAL;
>>
>>         CLASS(filename_maybe_null, name)(filename, at_flags);
>> @@ -424,6 +676,17 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char =
__user *, filename,
>>                 return error;
>>
>>         fileattr_to_file_attr(&fa, &fattr);
>> +       /*
>> +        * Caller doesn't know about masks, so it also doesn't know abou=
t
>> +        * xflags added in or after VER1.
>> +        * Zero out the masks and strip VER1+ xflags.
>> +        */
>
> See comment below on FS_XFLAGS_VER0_MASK
>
>> +       if (!(at_flags & AT_FILEATTR_MASKS)) {
>> +               fattr.fa_xflags &=3D FS_XFLAGS_MASK;
>> +               fattr.fa_xflags_rw_mask =3D 0;
>> +               fattr.fa_xflags_ro_mask =3D 0;
>> +       }
>> +
>>         error =3D copy_struct_to_user(ufattr, usize, &fattr,
>>                                     sizeof(struct file_attr), NULL);
>>
>> @@ -443,7 +706,8 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST=
);
>>
>> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
>> +       if ((at_flags &
>> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS))=
 !=3D 0)
>>                 return -EINVAL;
>>
>>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
>> @@ -452,7 +716,10 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char =
__user *, filename,
>>         if (usize > PAGE_SIZE)
>>                 return -E2BIG;
>>
>> -       if (usize < FILE_ATTR_SIZE_VER0)
>> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER=
1)
>> +               return -EINVAL;
>> +
>> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER=
1)
>>                 return -EINVAL;
>>
>>         error =3D copy_struct_from_user(&fattr, sizeof(struct file_attr)=
, ufattr,
>> @@ -460,9 +727,9 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>>         if (error)
>>                 return error;
>>
>> -       error =3D file_attr_to_fileattr(&fattr, &fa);
>> -       if (error)
>> -               return error;
>> +       if (!(at_flags & AT_FILEATTR_MASKS) &&
>> +           (fattr.fa_xflags_rw_mask || fattr.fa_xflags_ro_mask))
>> +               return -EINVAL;
>>
>>         CLASS(filename_maybe_null, name)(filename, at_flags);
>>         if (!name && dfd >=3D 0) {
>> @@ -479,6 +746,13 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char =
__user *, filename,
>>                         return error;
>>         }
>>
>> +       if (at_flags & AT_FILEATTR_MASKS)
>> +               fa.has_masks =3D true;
>> +
>> +       error =3D file_attr_to_fileattr(&fattr, &fa);
>> +       if (error)
>> +               return error;
>> +
>>         error =3D mnt_want_write(filepath.mnt);
>>         if (!error) {
>>                 error =3D vfs_fileattr_set(mnt_idmap(filepath.mnt),
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index 09e32b84e02a..fb158269b4ea 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -3,6 +3,11 @@
>>  #ifndef _LINUX_FILEATTR_H
>>  #define _LINUX_FILEATTR_H
>>
>> +/* Version UAPI's struct file_attr based on size */
>> +#define FILE_ATTR_SIZE_VER0 24
>> +#define FILE_ATTR_SIZE_VER1 40
>> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
>> +
>>  /* Flags shared betwen flags/xflags */
>>  #define FS_COMMON_FL \
>>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>> @@ -35,6 +40,10 @@
>>         (FS_XFLAG_COMMON | FS_XFLAG_RDONLY_MASK | FS_XFLAG_VALUES_MASK |=
 \
>>          FS_XFLAG_DIRONLY_MASK | FS_XFLAG_MISC_MASK)
>>
>> +/* Flags only for fa_ fields */
>> +#define FS_FILE_ATTR_XFLAGS_MASK \
>> +       (FS_XFLAGS_MASK | FS_XFLAG_PROJID)
>
> I think these two similarly named constants will be confusing
> for coders and reviewers and the special-casing of PROJID is
> a pain for documentation.
>
> How about FS_XFLAGS_VER[01]_MASK?
> Do not define FS_XFLAGS_MASK so each macro
> user will need to be converted to use the correct macro.
>
> Using alias FS_XFLAGS_LATEST_MASK could read nicely
> in some common helpers, e.g.:
>
>         fa->fsx_xflags &=3D FS_XFLAGS_LATEST_MASK;
>         return 0;
>
> explicit VER1 could read nicer in other helpers, e.g.
>
>         u64 mask =3D fa->has_masks ? FS_XFLAGS_VER1_MASK : FS_XFLAGS_VER0=
_MASK;

Hmm, I don't think I like this approach too much, since right now my
thinking for FS_XFLAGS_MASK is

"mask of only the already existing xflags + any xflag being added from
the FS_*_FL counterpart"

while FS_FILE_ATTR_XFLAGS_MASK is

"FS_XFLAGS_MASK + all the future xflags that will be added (like
MAYSHARE and BTIME)"

For PROJID, personally it could also just be put in FS_XFLAGS_MASK, my
concern is that it may break programs, even tho fsx_xflags is already
expected to grow (as per your 276e136bff7e ("fs: prepare for extending
file_get/setattr()")).

Thanks,
koraynilay

> Thanks,
> Amir.

[1]:

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 314d779e41d6..4eda4c165ac6 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,7 +185,7 @@ static int file_attr_to_fileattr(const struct file_attr=
 *fattr,
 	if (fattr->fa_xflags & ~mask)
 		return -EINVAL;
=20
-	if (fa->has_masks) {
+	if (fa->use_masks && fa->has_masks) {
 		u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
=20
 		if (rw_user_mask & ~FS_FILE_ATTR_XFLAGS_MASK)
@@ -301,6 +301,7 @@ static int fileattr_set_rmw_to_mask(struct file_kattr *=
fa,
 	fa->fsx_xflags =3D new_xflags;
 	fa->fsx_xflags_rw_mask =3D new_rw_mask;
 	fa->has_masks =3D true;
+	fa->use_masks =3D true;
=20
 	fa->fsx_valid =3D true;
 	fa->flags_valid =3D false;
@@ -374,6 +375,7 @@ static int fileattr_set_mask_to_rmw(struct file_kattr *=
fa,
 	fa->fsx_xflags =3D new_xflags;
 	fa->fsx_xflags_rw_mask =3D 0;
 	fa->has_masks =3D false;
+	fa->use_masks =3D false;
=20
 	fa->fsx_valid =3D true;
 	fa->flags_valid =3D false;
@@ -543,8 +545,19 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, st=
ruct dentry *dentry,
 	if (!inode_owner_or_capable(idmap, inode))
 		return -EPERM;
=20
+	if (fa->use_masks && !fa->has_masks)
+		return -EINVAL;
+
+	/* This comes from an older call or caller wanted VER0 RMW semantics */
+	if (!fa->use_masks)
+		fa->has_masks =3D false;
+
+	// should probably also verify run rmw_
+	//fa->has_masks =3D fa->use_masks;
+
 	if (fa->has_masks && !fa->fsx_xflags_rw_mask)
 		return 0;
+	//	return -EINVAL;
=20
 	inode_lock(inode);
 	err =3D vfs_fileattr_get(dentry, &old_ma);
@@ -754,8 +767,10 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __u=
ser *, filename,
 			return error;
 	}
=20
-	if (at_flags & AT_FILEATTR_MASKS)
+	if (at_flags & AT_FILEATTR_MASKS) {
 		fa.has_masks =3D true;
+		fa.use_masks =3D true;
+	}
=20
 	error =3D file_attr_to_fileattr(&fattr, &fa);
 	if (error)
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index f307d97b929e..6d15dfd07780 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -187,6 +187,7 @@ int ntfs_fileattr_get(struct dentry *dentry, struct fil=
e_kattr *fa)
 	fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
 	fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
 	fa->has_masks =3D true;
+	fa->use_masks =3D false;
 	return 0;
 }
=20
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 9a8de4190133..a5cbec020f16 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -64,7 +64,8 @@ struct file_kattr {
 	/* selectors: */
 	bool	flags_valid:1;
 	bool	fsx_valid:1;
-	bool	has_masks:1;
+	bool	has_masks:1;	/* struct has valid masks (get, only out) */
+	bool	use_masks:1;	/* equivalent to AT_FILEATTR_MASKS but for in-kernel ca=
lls (set, only in) */
 };
=20
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __use=
r *ufa);

--e01bc58a7f2d6a4d339c7a53f98549d89b59c7d0ff05f945a99f4ae2346f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawycogAKCRDmj22qf5IG
XIOGAQDUrFR8vb8imUGkutZCYz67Nd8jnSiU6oAp9Jnh4nMoDQEAldXNxKZwxZ1A
TqynL2oaIOoDHtgpn4vSw5EJ27g9hAk=
=P6KG
-----END PGP SIGNATURE-----

--e01bc58a7f2d6a4d339c7a53f98549d89b59c7d0ff05f945a99f4ae2346f--
