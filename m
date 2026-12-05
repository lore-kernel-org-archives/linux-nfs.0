Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510569;
	b=4JVVszvWGebeTiX6NKSYsixS7yfyf1Tp3rR/iF1rHXuwk+ug9C2MTIBP6dNX9kCNp1xW
	 51lGuPSBSwdjq3P5LX+I39/0ZjgnkGTiQTHcQLzvYKrQ1cRj2LpH+pPuhpxLNfMvHHTGo
	 2SPBHXN8+DvBieCr7o+PdVt3CngiJFt/wYdL9O6QsS60kmnChgcVDJFxloy/ZDJe/eQbD
	 L47y/9CoJzF7KRvclHypZTz+/ZWoSzRP22qoMYxF97QH+PGP/rk29zKjhWJPJfiyf4hyp
	 HdiQ+lEwLX9jRG1ergaR5WGigKP2HPIk/eWSYE0FyJmJNSqnauBOgyk5RySOuZOSAdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=Uu1QB40nnf5FodISJZ9Th2tCnwuHauF+EFwyBuoLcF4=;
	b=N8pQU+nJogbY271gMcjaM6Z7JBZmMkHEworHfipcFRHYa1J6QCOwNI2JxLMgstAnAiWU
	 YiVEm9tABiLsp4/kemPQ4la3FoIe95gx2RnlTKgJ0rU8Z7l4Z1VWfGcjtBNsxA0eCUDXC
	 3V8x88aKMqKrglSwrztdx9EXhMMjLMXSaRyxFMOU7IPF157wq++uRcYxs4R0N4Id3tncb
	 oDifE5yxzgqj907YWxB05FRWVf/5YElpCOnBlwDWe9C1B2VwMLUSTIxrdetMJ8Y1ceu76
	 1ewUv2slxwbZy6I6ezk3o9UAEDlFAqeI+xcgH7YkSK6bA3Nv7i1mCqt7ywy1bGvr3lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E747tLKi;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BE8606A31F
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 22:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E747tLKi
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so12556975e9.1
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 14:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796510567; x=1797115367; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uu1QB40nnf5FodISJZ9Th2tCnwuHauF+EFwyBuoLcF4=;
        b=E747tLKia0ABVkRAuYKRH2ewBrcJ3rL3moJwDGlPaXOA4Ia8Q6mDNv0Zdn1vlSLvtM
         Th97yX71yiVEcsdlXt/ZfeKcv247j2162SVqYCb37X6QWojvSxXGBQjub5gq2+3efzs4
         0oSDq7uTgF3wa+qQy9yHOoRlxu+yijVPctIszVKjUTxutrObbHrAgPy7PNkXYC3E7GSB
         6CRXqEcqcxXpEN3vl1nyuYqMLLZU1OIEloTV/qsJlcsAptTWvy1nZDrtHC3eyB6DzuRl
         jPMT+O3q5JSTuIKQnzdVhPGy2F/7iZDtJ0vtsi9mZqUUN7JuAifALrh7HOZqzSAtozWU
         i+AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796510567; x=1797115367;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uu1QB40nnf5FodISJZ9Th2tCnwuHauF+EFwyBuoLcF4=;
        b=R2rioVpct26S7Rm5beefjoxQLwLat9MFJybhnvIdm+1YJsIDx5G6faKof1HfFSJt4r
         L8lzC7XqM8Gl1OZM29pifN/S0BPq6Z0opfUVC4I0htwt1px+aURPOUtgwT1orZnGxL94
         nf4H7Fr0TJlUmlTuZX/DQLv6iBNLvLkSxYms5f7pnCEC3q8aksD1YdbBgFVhRBZujX/G
         bB0YeJn0pGOGTkBx1P8ywK0OVzd+du3acY/KLe7Q9bpFKYmEWp6iuBINvrwHQyAsiNnP
         6x6mOfglgarGtIvwXPYg8v8JKtARl7QWWqU/p2c0MaJYk/T+sFqXfb3j3/h2bOdc9+vu
         tYIg==
X-Forwarded-Encrypted: i=1; AL+hErEeyoM50y+YbxazflwqW3YjKhDJV64ausTBGNBCcAQP3AF1VrZId5Xm0QntEcV/iiTMH10V/MGgOvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/T9yQPod6xJMWRp/B9Tnh2n24yWS3pWATqvccqOqbLa4bBmrlJ
	F4dlRmqsiMkE2sZYCnHPxu5/kc3/pgyUDhMRlpzEWMnKnSD3KZeFRJp1
X-Gm-Gg: AZFdTZdv3rPUVbJoXxFRzL27VXWOP7JZlttKpxqxC/OreQI9LZGqYutKBPzkVr0AWtY
	hSKkjFqo2hbCDq4XOu+fj0J8/O+QPN+6tSR4SLNy9kFcoPO+haSdhc3MM7g2ovfJsuJAtkbz4ne
	A7qLdpSmTNWsGEtZ48JCsu5C0DM/ruLB1wsRwhiFtXj/vWRSLW2BCyS/2MLDSlRY1qc2FaOWX1U
	DbcIPbAnNZtHVhaP6oa9mQLx4vv1f3VSKeMOzIbG/GSuVhLDZIENMAUr+XNrRRSEx3/G0Kzd1gG
	iMCPGMzLyA2wv16BLyXhFiNJ8OF9Ln2eJiBDL3w35ZoObL+0Q8quvMnNbKG6AqW7UMxMc7lnz5u
	rCZ37zAiKJxkH0/frJ7T2IkuWpTrNvdquLAXDTVMUzaggLtciIRCAhnGPfcZH2Gjw6L05iBfvjb
	RIMI180vdkGenHGwzgtcmGjO9bYNgz9sBV0JBoyiqcdXOAtgCnY7s+9ycR1vPZ/L5cCQxM9vMiE
	iY9uxoqvgZZtP/NCusRfp9gGB0PG8qSCnRNHEcZrj54DhRwNg1vowxPAzY6TslDMEVDZ3vNv0Ie
	pOzszqABlnVAuojC0G7jx+A5ZA==
X-Received: by 2002:a05:600c:3b90:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bbeb8ef5d4mr116048345e9.24.1796510566953;
        Sat, 05 Dec 2026 14:42:46 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm258509155e9.10.2026.12.05.14.42.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 14:42:45 -0800 (PST)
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
 boundary=1a670cff5ab662f8df103676fe4b7cf959ba64662216cdded32f3b8dc0fc;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sat, 05 Dec 2026 23:42:44 +0100
Message-Id: <DND5UFNAGR68.3LL0L2F89B9UY@gmail.com>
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
Subject: Re: [PATCH v5 02/12] fs,overlayfs: rename FS_XFLAGS_MASK and
 shorten other internal macro names
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-3-koray.fra@gmail.com>
 <CAOQ4uxgfm6kqvGvDAXx2KtV43gKMcMmyDudAcCDeW_eod9iQ=A@mail.gmail.com>
In-Reply-To: <CAOQ4uxgfm6kqvGvDAXx2KtV43gKMcMmyDudAcCDeW_eod9iQ=A@mail.gmail.com>

--1a670cff5ab662f8df103676fe4b7cf959ba64662216cdded32f3b8dc0fc
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sat Dec 5, 2026 at 9:09 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> Rename FS_XFLAGS_MASK to FSX_FSXATTR_MASK and make the internal xflags
>> collection macros' names shorter so the code that uses them can be
>> cleaner and more readable.
>>
>> Add an explanatory comment for FS_COMMON_FL/FSX_COMMON, FSX_RDONLY_MASK
>> and FSX_FSXATTR_MASK, so it's clearer which xflags they include.
>>
>> Also add FSX_EXTSIZE_MASK to avoid long lines caused only by OR'ing
>> FS_XFLAG_EXTSIZE and FS_XFLAG_EXTSZINHERIT.
>>
>> Don't touch the names of the actual xflags macros as those are exposed
>> to userspace so they can't be easily changed.
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>
>> Sorry, dropped Reviewed-by: Amir Goldstein <amir73il@gmail.com> because
>> I added FSX_EXTSIZE_MASK.
>> (Wasn't sure if I could keep it or not)
>
> As long as you say what you change the re-review is easy so now
> may restore my RVB thanks.

Ok thanks.

> One comment though
>
> fs,overlayfs: rename FS_XFLAGS_MASK...
>
> lose the ",overlayfs" prefix please - it's out of context and
> a very robotic thing to do.
>
> The commit message is NOT a list of changed subsystem
>
> THIS is an fs: change. As such it can affect several filesystems
> it happens to affect only one (overlayfs)

Ah ok, yeah that makes sense.

Thanks,
koraynilay

> Thanks,
> Amir.
>
>>
>> Thanks.
>>
>>  fs/file_attr.c           | 16 ++++++++--------
>>  fs/overlayfs/copy_up.c   |  2 +-
>>  fs/overlayfs/inode.c     |  2 +-
>>  include/linux/fileattr.h | 34 +++++++++++++++++++++++-----------
>>  4 files changed, 33 insertions(+), 21 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 0f2975c9b7bc..cc1621d3b710 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -102,7 +102,7 @@ EXPORT_SYMBOL(vfs_fileattr_get);
>>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>>                                   struct file_attr *fattr)
>>  {
>> -       __u32 mask =3D FS_XFLAGS_MASK;
>> +       __u32 mask =3D FSX_FSXATTR_MASK;
>>
>>         memset(fattr, 0, sizeof(struct file_attr));
>>         fattr->fa_xflags =3D fa->fsx_xflags & mask;
>> @@ -122,7 +122,7 @@ static void fileattr_to_file_attr(const struct file_=
kattr *fa,
>>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __=
user *ufa)
>>  {
>>         struct fsxattr xfa;
>> -       __u32 mask =3D FS_XFLAGS_MASK;
>> +       __u32 mask =3D FSX_FSXATTR_MASK;
>>
>>         memset(&xfa, 0, sizeof(xfa));
>>         xfa.fsx_xflags =3D fa->fsx_xflags & mask;
>> @@ -141,12 +141,12 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>>                                  struct file_kattr *fa)
>>  {
>> -       __u64 mask =3D FS_XFLAGS_MASK;
>> +       __u64 mask =3D FSX_FSXATTR_MASK;
>>
>>         if (fattr->fa_xflags & ~mask)
>>                 return -EINVAL;
>>
>> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FS_XFLAG_RDONLY_MAS=
K);
>> +       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
>>         fa->fsx_extsize =3D fattr->fa_extsize;
>>         fa->fsx_projid =3D fattr->fa_projid;
>>         fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>> @@ -158,7 +158,7 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>>                                   struct fsxattr __user *ufa)
>>  {
>>         struct fsxattr xfa;
>> -       __u32 mask =3D FS_XFLAGS_MASK;
>> +       __u32 mask =3D FSX_FSXATTR_MASK;
>>
>>         if (copy_from_user(&xfa, ufa, sizeof(xfa)))
>>                 return -EFAULT;
>> @@ -166,7 +166,7 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>>         if (xfa.fsx_xflags & ~mask)
>>                 return -EOPNOTSUPP;
>>
>> -       fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FS_XFLAG_RDONLY_MASK)=
;
>> +       fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FSX_RDONLY_MASK);
>>         fa->fsx_extsize =3D xfa.fsx_extsize;
>>         fa->fsx_nextents =3D xfa.fsx_nextents;
>>         fa->fsx_projid =3D xfa.fsx_projid;
>> @@ -247,7 +247,7 @@ static int fileattr_set_prepare(struct inode *inode,
>>
>>         /* Extent size hints of zero turn off the flags. */
>>         if (fa->fsx_extsize =3D=3D 0)
>> -               fa->fsx_xflags &=3D ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZI=
NHERIT);
>> +               fa->fsx_xflags &=3D ~FSX_EXTSIZE_MASK;
>>         if (fa->fsx_cowextsize =3D=3D 0)
>>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
>>
>> @@ -290,7 +290,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>>
>>         /* initialize missing bits from old_ma */
>>         if (fa->flags_valid) {
>> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON=
;
>> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
>>                 fa->fsx_extsize =3D old_ma.fsx_extsize;
>>                 fa->fsx_nextents =3D old_ma.fsx_nextents;
>>                 fa->fsx_projid =3D old_ma.fsx_projid;
>> diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
>> index c147ad155b79..20f369863faf 100644
>> --- a/fs/overlayfs/copy_up.c
>> +++ b/fs/overlayfs/copy_up.c
>> @@ -220,7 +220,7 @@ static int ovl_copy_fileattr(struct inode *inode, co=
nst struct path *old,
>>         newfa.flags &=3D ~OVL_COPY_FS_FLAGS_MASK;
>>         newfa.flags |=3D (oldfa.flags & OVL_COPY_FS_FLAGS_MASK);
>>
>> -       BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
>> +       BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FSX_COMMON);
>>         newfa.fsx_xflags &=3D ~OVL_COPY_FSX_FLAGS_MASK;
>>         newfa.fsx_xflags |=3D (oldfa.fsx_xflags & OVL_COPY_FSX_FLAGS_MAS=
K);
>>
>> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
>> index f1c6df39d0ae..92df4f5c071e 100644
>> --- a/fs/overlayfs/inode.c
>> +++ b/fs/overlayfs/inode.c
>> @@ -709,7 +709,7 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
>>  static void ovl_fileattr_prot_flags(struct inode *inode, struct file_ka=
ttr *fa)
>>  {
>>         BUILD_BUG_ON(OVL_PROT_FS_FLAGS_MASK & ~FS_COMMON_FL);
>> -       BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
>> +       BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FSX_COMMON);
>>
>>         if (inode->i_flags & S_APPEND) {
>>                 fa->flags |=3D FS_APPEND_FL;
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index 09e32b84e02a..79371aa93a61 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -3,37 +3,49 @@
>>  #ifndef _LINUX_FILEATTR_H
>>  #define _LINUX_FILEATTR_H
>>
>> -/* Flags shared betwen flags/xflags */
>> +/*
>> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via eithe=
r UAPI
>> + * flavor. They must NOT include flags that are read-write via one API =
flavor
>> + * and read-only in another (e.g. CASEFOLD).
>> + */
>>  #define FS_COMMON_FL \
>>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
>>          FS_PROJINHERIT_FL | FS_VERITY_FL)
>>
>> -#define FS_XFLAG_COMMON \
>> +#define FSX_COMMON \
>>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
>>          FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
>>
>> -/* Read-only inode flags */
>> -#define FS_XFLAG_RDONLY_MASK \
>> +/*
>> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
>> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
>> + */
>> +#define FSX_RDONLY_MASK \
>>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
>>          FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
>>
>>  /* Flags to indicate valid value of fsx_ fields */
>> -#define FS_XFLAG_VALUES_MASK \
>> +#define FSX_VALUES_MASK \
>>         (FS_XFLAG_EXTSIZE | FS_XFLAG_COWEXTSIZE)
>>
>>  /* Flags for directories */
>> -#define FS_XFLAG_DIRONLY_MASK \
>> +#define FSX_DIRONLY_MASK \
>>         (FS_XFLAG_RTINHERIT | FS_XFLAG_NOSYMLINKS | FS_XFLAG_EXTSZINHERI=
T)
>>
>>  /* Misc settable flags */
>> -#define FS_XFLAG_MISC_MASK \
>> +#define FSX_MISC_MASK \
>>         (FS_XFLAG_REALTIME | FS_XFLAG_NODEFRAG | FS_XFLAG_FILESTREAM)
>>
>> -#define FS_XFLAGS_MASK \
>> -       (FS_XFLAG_COMMON | FS_XFLAG_RDONLY_MASK | FS_XFLAG_VALUES_MASK |=
 \
>> -        FS_XFLAG_DIRONLY_MASK | FS_XFLAG_MISC_MASK)
>> +/* Flags for fa/fsx_extsize value fields */
>> +#define FSX_EXTSIZE_MASK \
>> +       (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)
>> +
>> +/* Flags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
>> +#define FSX_FSXATTR_MASK \
>> +       (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
>> +        FSX_DIRONLY_MASK | FSX_MISC_MASK)
>>
>>  /*
>>   * Merged interface for miscellaneous file attributes.  'flags' origina=
tes from
>> @@ -69,7 +81,7 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags);
>>  static inline bool fileattr_has_fsx(const struct file_kattr *fa)
>>  {
>>         return fa->fsx_valid &&
>> -               ((fa->fsx_xflags & ~FS_XFLAG_COMMON) || fa->fsx_extsize =
!=3D 0 ||
>> +               ((fa->fsx_xflags & ~FSX_COMMON) || fa->fsx_extsize !=3D =
0 ||
>>                  fa->fsx_projid !=3D 0 || fa->fsx_cowextsize !=3D 0);
>>  }
>>
>> --
>> 2.56.1.dirty
>>



--1a670cff5ab662f8df103676fe4b7cf959ba64662216cdded32f3b8dc0fc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxSTZAAKCRDmj22qf5IG
XN+zAP93jMrLIxqGOmWSeeyl3cHviYFzPDFs57JIYhDdnC8AdAEAooCGBcfsMzD4
TujymZ2hNoQ+qJXw4HYKmxlo5nyNkgQ=
=Q63G
-----END PGP SIGNATURE-----

--1a670cff5ab662f8df103676fe4b7cf959ba64662216cdded32f3b8dc0fc--
