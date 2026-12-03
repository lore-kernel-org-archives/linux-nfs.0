Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796340117;
	b=d6x9FP3YuKMGWVa9xucm59HU2/bYwFHTSDuRwqXp2OBcIlsanolmq9XTplipMOyRCNKt
	 T7JkfhSjJab6tniAyj1Stc4sM1NSEBmckVTEOX3nv2uhdt8IyX/waZ58tK6w3S1QL5jqb
	 o6zWJfbY179YUZIU33DCxZQ6dvS5OyerFx1OjsTuQmxFeqp7yfyQDLO6G+lNaUMZXv18q
	 vwK+PXV2Na5YG4qncv7qMzd1ryVcMrTdLFdBUe9cQxrp+Hw1IV4+BM5KAnbuDjdUle24M
	 2mtxys42VI5k9ZLLD6FnBfG8RKbLzFQap/h/qU/HxBC/DpDRgMrkBwCfBU0pPVwhpPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:
	 References:In-Reply-To;
	bh=cwrS0z1oL9KsuOoP83HJZ9m92rTMSNga65U6WYaNX00=;
	b=Iin7L7bnOGCUWoov47Mc/64U7oTAdWfqrf87+gRZE8OjgXr6UlkV3MFKObeErHfQLoEn
	 dXtJJJBjGggOfIVDzMXhkrOSQ0ApmPsvsDGr/1VKQdzudZnTi2i9LyVmyP2j9OdxheEP1
	 oj9mSbP1Xa0GjYHvFLGj2nkXt/zoKwiQ/T6vM/axGZBweQQx3JiHQNLYSbXwSqsLpKlkL
	 VDauChAhK4tnF9Mbo2XxILwTlVE+cFRkLFW3t/ZkRvP3bKccy8iFbiJZ1Ib+YhvyUfdyL
	 CqGBzjnHC3dFVltWpIs+zQG0MTrYzdf9WeLbuIwyf6dugrCfTekZEWHvFWXmq3WhZ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEBCwZe5;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85F3606A330
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 23:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85F3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEBCwZe5
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso80641f8f.2
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 15:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796340114; x=1796944914; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cwrS0z1oL9KsuOoP83HJZ9m92rTMSNga65U6WYaNX00=;
        b=XEBCwZe54il0I56pTVp5NfY5Ggud6VC0Hbiw5S+Np0cf743RHhvZjV6V6zQzkfrbqP
         x2oAGubbJp1YXnP2fPVtslbhgJIcIAkL+nsj9E4GTy4dm5GVjFKUEjqLCTpBREEBLrHi
         ZZPFevXJjHvQ1Fl9JWB7eIWaKRlVVH2EugifO1JKzbB/leDybx77FxKpKArZOZRZCTz8
         8dbK+BiVOvV6F44xx7TgTelAEFNwH52oKWNAfophatfPfz4ndb8Kim2NXA5J8ZA6jE9P
         AGX8aFVeCtvWr9kk4aGlVb0wQOu2yrQfORywFqGzHZ/JHn6zesyaC8rpI7D0snjyrKMs
         5/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796340114; x=1796944914;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cwrS0z1oL9KsuOoP83HJZ9m92rTMSNga65U6WYaNX00=;
        b=huUG/arntvL8Cat5Wk1mbquML+Vu3D1qQiNqfYzQMo5bJqo+oNW4PAjaOuoTKjANUC
         hERtNJRwcxCPryIu9njLUC6J6Gt3cae30xEUueg7CR9QqEk1dCfuVWwVstg4aIsJv0iR
         HPNDErS4++b2pAW26y0z9Ye1LPVKWJiI9QVDU5Rlze4130r4y+9YqV4rwpiEFPyWygzY
         na8Yb6GCZvsWwHDJpGuVt7GtrZisVasgXHnK7z0m98ycaALsTGFwWERNqAwZgqyflyv5
         GiiEnrDPYlVILoOqj6Z3kT7xb5RMcDuB1SKTyzQXY3LPjktDmfDTVUBkR+PWLyamO8dw
         IEGw==
X-Forwarded-Encrypted: i=1; AL+hErFZCn7ju6uN7j3POJfuriuZL8W0U4cRxLZ147X/sJZWCCbmS0p8FbygtysNLKjKIUZxUIYQ+UbS47g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zk25r2TP8pX7bMbHXUOY/L1f6X6dLDGJeLCA6FZfEVRnFpTfP
	j/G4r+i8fVMAVvb/z/S1GXRKi6429IBD7qmrxEZ2X8wBQKITQyEUKYWH
X-Gm-Gg: AZFdTZfYcZytsDTwDVB4O+H7H6QvD4NDlFVILyIgYDI1HBTB3Li923aXlIMFDjVpUw9
	PBLdNTjNSQ3Ly3Nn2+LBI3jqXuzt4vwq61X47DdvKKIqZCg8IYas+uOmGdYLtaxug2jg4dcu8tJ
	1c2lhMCuUexcJ7XymUTR1ZJ8TgX/nTVUr+K5d9xDYwkPraQ8pmViWCLBK8pYXXx7rgI0GUoRDXA
	jzU9hTZWjOTa6vkIP3JNw/F5TG7MslG9JGdpVuhCD1VtAusI7aDkmhXJUTtC9P4O24bNnnRzCp/
	8ADQ1hrGmpdo7Ml34YHAlr8sN0QS2s1ovHrPPT/sRKrItPpMBfs5PI7nmhE1HuW0w9qbkhvjUMz
	gsuVx80/K8k5zt1HrRJdBZE6M1LH0r3x7CxS9CfFXbQwj3+ifrnqXyqI8n5u8oXGppRP1Y/iS3T
	orBMhHY9F0BkhQQdL+g52XSw0YKYoVcOSAuzP8exwksvHHGCKXqmWEvCcH01wB2Yx8YHmPDx1nI
	pSzGEgdL425+23Yuu1yTGiC4feNO73EHyrwvXvjTEgvws4zGF7Hp9MWo6nQBKjACDmNuUV+JnSa
	NAIwZCtXUda5k/UrVjKTgc04Rw==
X-Received: by 2002:a5d:64c4:0:b0:48b:1a0:5630 with SMTP id ffacd0b85a97d-4d1eb8cc82cmr784367f8f.41.1796340113932;
        Thu, 03 Dec 2026 15:21:53 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm1923905f8f.10.2026.12.03.15.21.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 15:21:53 -0800 (PST)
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
 boundary=71ef4a3dae4513f61972fedf5a2855b47772d643efc6f3ea5c41de74144c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 00:21:51 +0100
Message-Id: <DNBHFASLMAOZ.2F702JNDW1KR@gmail.com>
From: "koraynilay" <koray.fra@gmail.com>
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
Subject: Re: [PATCH v4 3/7] fs: add xflags masks to fileattr API
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-4-koray.fra@gmail.com>
 <CAOQ4uxgtiFXP=JYgj_451DrACaCync1acQwfescBRGKxRtm80w@mail.gmail.com>
In-Reply-To: <CAOQ4uxgtiFXP=JYgj_451DrACaCync1acQwfescBRGKxRtm80w@mail.gmail.com>

--71ef4a3dae4513f61972fedf5a2855b47772d643efc6f3ea5c41de74144c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 12:13 AM CET, Amir Goldstein wrote:
> On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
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
>>     instead and the value is 0, this informs the kernel to unset/clear
>>     that value (if the value field is non-zero it gets rejected with
>>     -EINVAL).
>>
>> To achieve this, add fa_xflags_rw_mask and fa_xflags_ro_mask to struct
>> file_attr, both __u64 to match fa_xflags' size, and bump
>> FILE_ATTR_SIZE_LATEST to FILE_ATTR_SIZE_VER1.
>>
>> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
>> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use masks,
>> otherwise normal RMW semantics are used.
>>
>> Add equivalent masks and has_masks, use_masks and get_only_masks
>> selectors to struct file_kattr, so we can know when a user of this API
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
>> - on SET: convert the input as necessary for non-masks filesystems or
>>   pass the input directly to the filesystem if it supports masks; if the
>>   rw_mask is 0, reject it with -EINVAL.
>>
>> To make both non-masks and masks programs interact correctly with both
>> non-masks and masks filesystems, add:
>> - xflags_to_flags() / flags_to_xflags(): use fileattr_fill_*() to
>>   convert FS_XFLAG_* xflags to their FS_*_FL flag counterpart and
>>   vice-versa, returning only the converted bitmask;
>> - fileattr_set_from_masks() / fileattr_set_to_masks(): convert
>>   between non-masks read-modify-write API and masks API.
>>
>> Furthermore, add the missing FS_XFLAG_PROJID xflag, to allow userspace
>> to set the Project ID using file_[gs]etattr() by leveraging the new
>> masks. In order to prevent FS_IOC_FSSETXATTR from accepting
>> FS_XFLAG_PROJID, add FSX_FILEATTR_MASK (superset of FSX_FSXATTR_MASK) to
>> support new xflags and FSX_FSXATTR_SET_MASK to allow masked requests to
>> use FS_XFLAG_PROJID on filesystems without masks.
>>
>> Finally, move FILE_ATTR_SIZE_* constants from the user-facing
>> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c             | 365 +++++++++++++++++++++++++++++++++----
>
> This patch is too much for me I cannot review it as is
>
> Try to use mechanical smaller steps which are easier to review
>
> Some suggestions from the bot:
> 1. switch fileattr_set_prepare() to xflags + factor out
> fileattr_set_convert() (no functional change)
> 2. kernel-internal masks in file_kattr + fileattr_set_to_masks()
> 3. uapi: AT_FILEATTR_MASKS, file_attr masks + fileattr_set_from_masks()
> 4. FS_XFLAG_PROJID
>
> Honestly, I don't know if those are good suggestion and I really don't
> care how it is split, just try to frikin read it yourself -
> it's too big to swallow - or maybe I am too old for this - a dinosaur
> still trying to read a patch with human eyes :)

Yeah, totally fair, I wouldn't mind reading it whole, but I also have a
lot of time to dedicate to this and I especially don't have any other
patches to review :D

>>  include/linux/fileattr.h   |  29 ++-
>>  include/uapi/linux/fcntl.h |   6 +
>>  include/uapi/linux/fs.h    |  36 +++-
>>  4 files changed, 394 insertions(+), 42 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 226ee34fde2d..3b3e84226f71 100644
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
>> +               fa->fsx_xflags_rw_mask &=3D FSX_FILEATTR_MASK;
>> +               fa->fsx_xflags_ro_mask &=3D FSX_FILEATTR_MASK;
>> +       }
>> +       fa->fsx_xflags &=3D FSX_FILEATTR_MASK;
>> +
>> +       return 0;
>>  }
>>  EXPORT_SYMBOL(vfs_fileattr_get);
>>
>>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>>                                   struct file_attr *fattr)
>>  {
>> -       __u32 mask =3D FSX_FSXATTR_MASK;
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
>> @@ -141,15 +172,62 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>>                                  struct file_kattr *fa)
>>  {
>> -       __u64 mask =3D FSX_FSXATTR_MASK;
>> +       bool use_masks =3D fa->use_masks && fa->has_masks;
>> +       u64 mask =3D use_masks ? FSX_FILEATTR_MASK : FSX_FSXATTR_MASK;
>>
>>         if (fattr->fa_xflags & ~mask)
>>                 return -EINVAL;
>>
>> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
>> -       fa->fsx_extsize =3D fattr->fa_extsize;
>> -       fa->fsx_projid =3D fattr->fa_projid;
>> -       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>> +       if (use_masks) {
>
> It's too frikin long scope to stay in an if statement it needs a helper
> functions need to be shorter and avoid unneeded nesting.

Fair, I will also try to find a way (if it exists) to abstract the value
fields checks so we don't need to repeat the 3 if elses in 3 difference
places in the code. I had it in mind while doing v3 already, but didn't
get around to it.

> Sorry I cannot give more constructive feedback.
>
> That's what bots are for :-p

The bots will make even longer commit messages though :)

Thanks,
koraynilay

> Thanks,
> Amir.
>
>
>> +               u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
>> +               u64 tmp_xflag =3D 0;
>> +
>> +               if (rw_user_mask & ~FSX_FILEATTR_MASK)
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
>> +               /*
>> +                * For value attributes, clearing the xflag bit in fa_xf=
lags
>> +                * while selecting it in rw_mask requires the field valu=
e to
>> +                * be 0, to prevent accidental resets.
>> +                */
>> +               tmp_xflag =3D FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT;
>> +               if (fa->fsx_xflags & tmp_xflag)
>> +                       fa->fsx_extsize =3D fattr->fa_extsize;
>> +               else if ((rw_user_mask & tmp_xflag) && fattr->fa_extsize=
)
>> +                       return -EINVAL;
>> +               else
>> +                       fa->fsx_extsize =3D 0;
>> +
>> +               tmp_xflag =3D FS_XFLAG_PROJID;
>> +               if (fa->fsx_xflags & tmp_xflag)
>> +                       fa->fsx_projid =3D fattr->fa_projid;
>> +               else if ((rw_user_mask & tmp_xflag) && fattr->fa_projid)
>> +                       return -EINVAL;
>> +               else
>> +                       fa->fsx_projid =3D 0;
>> +
>> +               tmp_xflag =3D FS_XFLAG_COWEXTSIZE;
>> +               if (fa->fsx_xflags & tmp_xflag)
>> +                       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>> +               else if ((rw_user_mask & tmp_xflag) && fattr->fa_cowexts=
ize)
>> +                       return -EINVAL;
>> +               else
>> +                       fa->fsx_cowextsize =3D 0;
>> +       } else {
>> +               fileattr_fill_xflags(fa,
>> +                                    fattr->fa_xflags & ~FSX_RDONLY_MASK=
);
>> +               fa->fsx_extsize =3D fattr->fa_extsize;
>> +               fa->fsx_projid =3D fattr->fa_projid;
>> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>> +       }
>>
>>         return 0;
>>  }
>> @@ -175,6 +253,178 @@ static int copy_fsxattr_from_user(struct file_katt=
r *fa,
>>         return 0;
>>  }
>>
>> +/*
>> + * Convert FSSETXATTR input format without masks, coming from userspace=
, to
>> + * input format with masks, for filesystems that already support masks.
>> + */
>> +static int fileattr_set_to_masks(struct file_kattr *fa,
>> +                                const struct file_kattr *old_ma)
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
>> +               changed &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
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
>> +       fa->use_masks =3D true;
>> +
>> +       fa->fsx_valid =3D true;
>> +       fa->flags_valid =3D false;
>> +
>> +       return 0;
>> +}
>> +
>> +/*
>> + * Convert input format with masks, coming from userspace, to FSSETXATT=
R input
>> + * format without masks, for filesystems that don't support masks yet.
>> + */
>> +static int fileattr_set_from_masks(struct file_kattr *fa,
>> +                                  const struct file_kattr *old_ma)
>> +{
>> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
>> +       u32 new_xflags =3D fa->fsx_xflags;
>> +       u32 new_flags =3D 0;
>> +       u32 tmp_xflag =3D 0;
>> +
>> +       if (rw_user_mask & ~FSX_FSXATTR_SET_MASK)
>> +               return -EOPNOTSUPP;
>> +
>> +       /* Do RMW. */
>> +       new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
>> +
>> +       /* RMW filesystems only expect writable fsxattr xflags. */
>> +       new_xflags &=3D FSX_FSXATTR_SET_MASK;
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
>> +       fa->use_masks =3D false;
>> +
>> +       fa->fsx_valid =3D true;
>> +       fa->flags_valid =3D false;
>> +
>> +       return 0;
>> +}
>> +
>> +/*
>> + * Handle converting between FSSETXATTR and masks formats based on user=
space and
>> + * filesystem support.
>> + * Preserve unchanged bits from old_ma.
>> + */
>> +static int fileattr_set_convert(struct file_kattr *fa,
>> +                               const struct file_kattr *old_ma)
>> +{
>> +       bool fs_has_masks =3D old_ma->has_masks && !old_ma->get_only_mas=
ks;
>> +
>> +       if (fa->has_masks) {
>> +               if (!fs_has_masks)
>> +                       return fileattr_set_from_masks(fa, old_ma);
>> +
>> +               /* Both have masks, pass the request through. */
>> +               return 0;
>> +       }
>> +
>> +       if (fs_has_masks)
>> +               return fileattr_set_to_masks(fa, old_ma);
>> +
>> +       fa->fsx_xflags_rw_mask =3D 0;
>> +
>> +       /* Initialize missing bits from old_ma. */
>> +       if (fa->flags_valid) {
>> +               /* FS_IOC_SETFLAGS */
>> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
>> +               fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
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
>> @@ -185,17 +435,27 @@ static int fileattr_set_prepare(struct inode *inod=
e,
>>                               const struct file_kattr *old_ma,
>>                               struct file_kattr *fa)
>>  {
>> +       u32 rw_user_mask =3D fa->has_masks ?
>> +                          fa->fsx_xflags_rw_mask : FSX_FILEATTR_MASK;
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
>> @@ -204,21 +464,21 @@ static int fileattr_set_prepare(struct inode *inod=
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
>> @@ -250,6 +510,8 @@ static int fileattr_set_prepare(struct inode *inode,
>>                 fa->fsx_xflags &=3D ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZI=
NHERIT);
>>         if (fa->fsx_cowextsize =3D=3D 0)
>>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
>> +       if (fa->fsx_projid =3D=3D 0)
>> +               fa->fsx_xflags &=3D ~FS_XFLAG_PROJID;
>>
>>         return 0;
>>  }
>> @@ -283,21 +545,24 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>>         if (!inode_owner_or_capable(idmap, inode))
>>                 return -EPERM;
>>
>> +       if (fa->use_masks && !fa->has_masks)
>> +               return -EINVAL;
>> +
>> +       /* This comes from an older call or caller wanted VER0 semantics=
 */
>> +       if (!fa->use_masks)
>> +               fa->has_masks =3D false;
>> +
>> +       if (fa->has_masks && !fa->fsx_xflags_rw_mask)
>> +               return -EINVAL;
>> +
>>         inode_lock(inode);
>>         err =3D vfs_fileattr_get(dentry, &old_ma);
>>         if (err)
>>                 goto out;
>>
>> -       /* initialize missing bits from old_ma */
>> -       if (fa->flags_valid) {
>> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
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
>> @@ -390,7 +655,8 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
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
>> @@ -399,7 +665,10 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char =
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
>> @@ -424,6 +693,17 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char =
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
>> +       if (!(at_flags & AT_FILEATTR_MASKS)) {
>> +               fattr.fa_xflags &=3D FSX_FSXATTR_MASK;
>> +               fattr.fa_xflags_rw_mask =3D 0;
>> +               fattr.fa_xflags_ro_mask =3D 0;
>> +       }
>> +
>>         error =3D copy_struct_to_user(ufattr, usize, &fattr,
>>                                     sizeof(struct file_attr), NULL);
>>
>> @@ -443,7 +723,8 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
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
>> @@ -452,7 +733,10 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char =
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
>> @@ -460,9 +744,9 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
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
>> @@ -479,6 +763,15 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char =
__user *, filename,
>>                         return error;
>>         }
>>
>> +       if (at_flags & AT_FILEATTR_MASKS) {
>> +               fa.has_masks =3D true;
>> +               fa.use_masks =3D true;
>> +       }
>> +
>> +       error =3D file_attr_to_fileattr(&fattr, &fa);
>> +       if (error)
>> +               return error;
>> +
>>         error =3D mnt_want_write(filepath.mnt);
>>         if (!error) {
>>                 error =3D vfs_fileattr_set(mnt_idmap(filepath.mnt),
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index c26f70aaa3b8..4db19556981a 100644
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
>> @@ -31,11 +36,25 @@
>>  #define FSX_MISC_MASK \
>>         (FS_XFLAG_REALTIME | FS_XFLAG_NODEFRAG | FS_XFLAG_FILESTREAM)
>>
>> -/* xflags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
>> +/* xflags supported by FS_IOC_FS[GS]ETXATTR and VER0 file_[gs]etattr() =
*/
>>  #define FSX_FSXATTR_MASK \
>>         (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
>>          FSX_DIRONLY_MASK | FSX_MISC_MASK)
>>
>> +/*
>> + * Writable xflags for filesystems that don't support masks.
>> + * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which =
lacks
>> + * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
>> + * Include FS_XFLAG_PROJID here so masked callers can use it to select =
project
>> + * ID changes on unmasked filesystems.
>> + */
>> +#define FSX_FSXATTR_SET_MASK \
>> +       ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>> +
>> +/* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MAS=
KS */
>> +#define FSX_FILEATTR_MASK \
>> +       (FSX_FSXATTR_MASK | FS_XFLAG_PROJID)
>> +
>>  /*
>>   * Merged interface for miscellaneous file attributes.  'flags' origina=
tes from
>>   * ext* and 'fsx_flags' from xfs.  There's some overlap between the two=
, which
>> @@ -46,6 +65,9 @@ struct file_kattr {
>>         u32     flags;          /* flags (FS_IOC_GETFLAGS/FS_IOC_SETFLAG=
S) */
>>         /* struct fsxattr: */
>>         u32     fsx_xflags;     /* xflags field value (get/set) */
>> +       u32     fsx_xflags_rw_mask; /* supported writable xflags (get) /
>> +                                      flags to set (set) */
>> +       u32     fsx_xflags_ro_mask; /* supported read-only xflags (get) =
*/
>>         u32     fsx_extsize;    /* extsize field value (get/set)*/
>>         u32     fsx_nextents;   /* nextents field value (get)   */
>>         u32     fsx_projid;     /* project identifier (get/set) */
>> @@ -53,6 +75,11 @@ struct file_kattr {
>>         /* selectors: */
>>         bool    flags_valid:1;
>>         bool    fsx_valid:1;
>> +       bool    has_masks:1;    /* struct has valid masks (get/set) */
>> +       bool    use_masks:1;    /* equivalent to AT_FILEATTR_MASKS but f=
or
>> +                                  in-kernel calls (set) */
>> +       bool    get_only_masks:1;/* Transitional: filesystem doesn't sup=
port
>> +                                   rw_mask for set, but supports ro_mas=
k on get */
>>  };
>>
>>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __=
user *ufa);
>> diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
>> index faa63d0b60d2..7347efb3df3c 100644
>> --- a/include/uapi/linux/fcntl.h
>> +++ b/include/uapi/linux/fcntl.h
>> @@ -191,4 +191,10 @@ struct delegation {
>>  #define AT_EXECVE_CHECK                0x10000 /* Only perform a check =
if execution
>>                                            would be allowed. */
>>
>> +/* Flags for file_getattr(2) / file_setattr(2). */
>> +#define AT_FILEATTR_MASKS      0x001   /* Advertise knowing and being a=
ble to
>> +                                          handle the struct file_attr f=
ields
>> +                                          fa_xflags_rw_mask and
>> +                                          fa_xflags_ro_mask */
>> +
>>  #endif /* _UAPI_LINUX_FCNTL_H */
>> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
>> index a13c7b32a1bd..337bb00b0e64 100644
>> --- a/include/uapi/linux/fs.h
>> +++ b/include/uapi/linux/fs.h
>> @@ -225,9 +225,34 @@ struct fsxattr {
>>         unsigned char   fsx_pad[8];
>>  };
>>
>> -/*
>> - * Variable size structure for file_[sg]et_attr().
>> +/**
>> + * struct file_attr - Variable size structure for file_getattr() / file=
_setattr().
>> + *
>> + * @fa_xflags: Bit mask of zero or more FS_XFLAG_* file attribute flags=
 to be
>> + *             set/unset (in) or currently enabled (out) on the inode. =
See
>> + *             :ref:`Flag Reference <fileattr_flags>` for a list of fla=
gs.
>> + * @fa_extsize: Extent size allocator hint in bytes, value of the
>> + *              FS_XFLAG_EXTSIZE/FS_XFLAG_EXTSZINHERIT xflag. This valu=
e
>> + *              suggests a preferred extent size for new allocations. (=
in/out)
>> + * @fa_nextents: Number of data extents in the file, read-only. Filled =
in by
>> + *               file_getattr(2) and ignored by file_setattr(2). (out)
>> + * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by qu=
ota
>> + *             systems quotactl(2) to group related files. (in/out)
>> + * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value=
 of
>> + *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred=
 extent
>> + *                 size for CoW operations. (in/out)
>> + * @fa_xflags_rw_mask: Bit mask of writable xflags supported by the fil=
esystem
>> + *                     (out). Bit mask of xflags that need to be set to=
 their
>> + *                     corresponding on/off state in @fa_xflags and, if=
 present,
>> + *                     to their @fa_* value (in) ("flags that userspace=
 wants
>> + *                     to change"). See :ref:`Masks <masks>` for detail=
s.
>> + * @fa_xflags_ro_mask: Bit mask of read-only xflags supported by the fi=
lesystem
>> + *                     (out). See :ref:`Masks <masks>` for details.
>>   *
>> + * Note: @fa_xflags_rw_mask and @fa_xflags_ro_mask need the
>> + * ``AT_FILEATTR_MASKS`` at_flag to be used.
>> + */
>> +/*
>>   * Note. This is alternative to the structure 'struct file_kattr'/'stru=
ct fsxattr'.
>>   * As this structure is passed to/from userspace with its size, this ca=
n
>>   * be versioned based on the size.
>> @@ -238,11 +263,10 @@ struct file_attr {
>>         __u32 fa_nextents;      /* nextents field value (get)   */
>>         __u32 fa_projid;        /* project identifier (get/set) */
>>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>> +       __u64 fa_xflags_rw_mask;/* supported writable xflags (get) / fla=
gs to set (set) */
>> +       __u64 fa_xflags_ro_mask;/* supported read-only xflags (get) */
>>  };
>>
>> -#define FILE_ATTR_SIZE_VER0 24
>> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
>> -
>>  /*
>>   * Flags for the fsx_xflags field
>>   */
>> @@ -270,6 +294,8 @@ struct file_attr {
>>   */
>>  #define FS_XFLAG_CASEFOLD      0x00040000      /* case-insensitive look=
ups */
>>  #define FS_XFLAG_CASENONPRESERVING 0x00080000  /* case not preserved */
>> +#define FS_XFLAG_PROJID                0x00100000      /* project ID */
>> +
>>  #define FS_XFLAG_HASATTR       0x80000000      /* no DIFLAG for this   =
*/
>>
>>  /* the read-only stuff doesn't really belong here, but any other place =
is
>> --
>> 2.56.0
>>



--71ef4a3dae4513f61972fedf5a2855b47772d643efc6f3ea5c41de74144c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxH5jwAKCRDmj22qf5IG
XGvVAP4rhbihET+y0BUV9MQODUClpI/PX4pKWSqkuCK2msEmFgD9HKNmM4PovBcm
cNPJuw06IYeiOu0N6lsumXnIKzWHJw8=
=Yp89
-----END PGP SIGNATURE-----

--71ef4a3dae4513f61972fedf5a2855b47772d643efc6f3ea5c41de74144c--
