Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335830;
	b=OXeKt504jy+Du07FkgJo5hOudBHvMadizBy8oKCOwUAgqLyufkSVMmsnRCXRpwb71hJN
	 ZXwryFxKj0scGb5DZxrj48cTgLU93g4UqzueB3ZvOO2hqWYsFlC6/ceW1I7u8gaLqIKfz
	 oYHmVg+2galCDWEYKTSsSszMWD7OiNo6AwTUYvni81i1SxjN5aU9J2J8w3iRMZQGOZ3E7
	 EADSUzM0kiSogWJ8PREkJTPmZg0vMZq3gvwiLR90u6Sel1/I9Fn9AbYJqvofXUn062VBH
	 SK+FVEp/EOmdKZYky93BehyFfjH+DROiz3ZbJ+nWeEBiGse5gYVOQ831Uczay3bXa0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=53REAxB0GpyeosGmMQ1v4gKAIsdYctj8eTzbHx/2t+Q=;
	b=CyPF9BHrezLZxwYI/MKv3O8u5DT6HA8XEC7mc4a6pn32dlODLeN/PUB1Yz3YQzsnAKDC
	 0I2XyVnhT8B3t8YcXNvvl/2ZbwfAL3tI7eU99W/Fqrl/AKd95sFuYHFoT7QfbtxNKmobS
	 BmOdg0UHsjzXPSd4yrXAHTeH2WRgnxUI2Kl6LLE/ltGR8WQuptABN+Sh2FbUplmIEaRuy
	 6lpuPw5+7MGxWdc0VBLNfCZnOetLt9IUlKufhGJ96zfe70hM5NwVTqa2/HZxL/0hNyCzy
	 TnZsifoFxp9hpw+dcJCfrHkVDIQx/+lsvJha7xvizJfGEcmrrQaYKlbOUSlZXK+F4Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNWA98pI;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80548606A334
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 22:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80548606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNWA98pI
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so2051015e9.0
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 14:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335828; x=1796940628; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=53REAxB0GpyeosGmMQ1v4gKAIsdYctj8eTzbHx/2t+Q=;
        b=wNWA98pIJ2n8QD8mJUVHQXDqaerOUhCOArUZM7w1eeQMmZtWGnydj1GYhc+S8hyqzU
         pXKU1/k3w5Li/TwTCQJbbEBsRxn8KLfCnJFStUbtkkdLrZmZcwUNxRuCN9hjzfdCwgDM
         89cigE7RnOa760c1FwOdocYfN8RleXGEr1UcIXN6mric+yg7ZGFSarpvUu+EfAbcMoH+
         l2a9EGQaqzzLP86HFnNKwRCW3TWUzJNVxQSIUEI/uwT4e0UPkQnGlVRRnMDPU6Cruu2m
         pNbGL3HsZUyFpDvvWlWtSMf3bMFZjoXDlwV5FWUtB/tRdDI/qXjf1Z+s1/FrpD2AM1Kr
         0czQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335828; x=1796940628;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=53REAxB0GpyeosGmMQ1v4gKAIsdYctj8eTzbHx/2t+Q=;
        b=G5KzmRJODPw8zgZoGddvZsEUIbO73xh8LO77jGANENMIlphB7cjReQc5DSE/1NubM1
         00YiEkbn0MTu2erTJrTMZTVS1ZMpMZk7dK9IPvaVgS55zYTutFSuf6w7UwRy48Sh3qO2
         BxhrG8eMpxHOmumYsmq3gVIwp5yCAk2cupXLT2aIrKeFzk9bvDVi3+3QDIqRZtfbdIge
         GuwHyshckzyCJGptCHX6VE4cxa3eqV/cCslpxdLea7zgIqmhwkBaM/mEK1sGp1An/V4I
         N4SSr8Y3oltwsoJT3rFsigqmtCu2ydHVocU4Edw19HeH0fjta0VoE7ExaWqpPFnuwRF3
         ZNaw==
X-Forwarded-Encrypted: i=1; AL+hErEbg+Vy1v9LSzLJdh340joZm7KUPuoctntxuyjy2+XijeJAXsh7FAba1DRJPeLUj+ENnNDEC8pfazI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fvB+PpSSjH8WrGBl4AbUtqsVy9KP7FxnK5KIs+0g2qZ/o4+yd
	GslmK6zPPr+NtQFnvakF+kmqSO8p6TsmsgN5CNHe9IwCXSc0etKhGArA
X-Gm-Gg: AZFdTZe7hnsZosPa+e+oKazUt1u7EJRi7onS6vR+7U+VzQcYAg86n6Fvdq+d6qClFbk
	CEHnS3MTbjpnHjRmI4dVkMsefBRywXUk38wMpEmyvM28E/b8gDhjy2LYnIAtzSbMVvBo2nCCTfM
	GoFQmIv/UEfooTxJ4rse6NtpepZzZnGeFJ6HRLseMjqM1XItDdDu9qJh593LbH8Vqr4bVCd90ue
	n7y0k4wJMeFWfRCOaEBjmqOMH6HGi3Gjtt9tzVWcSdkgiDVbZEnP7XE/zzUhWsHlwlJNBMimPob
	DePshX7tM0kgcDBPgGbVmpAgnmz+XDehMSg6RJwP16kIRkwVAwoY2ELrjCp06wgPUNqg0AwlciK
	bIuXWrg2NDNFfuGTqE754Qa+SpZMYo/4Gcy+kbP6jHV7EwfHAr9cTqdSPOZ/Lf+m3vvX7Y3b+M6
	RPyWt02v00fn4NgFp0k3A/w/faq5q1plt1dQD2xEirR7BxL37P5w3+PCJ5eVIaSWs4UVeE4MLSi
	i+cNp89yBUvHw8/yBTOeFFm7+suWrtQjte4T73cpuZxofxFskBJnA+HxyoAzw5D//ZlAFM88hVq
	LPs40CGxyihyojtC1RIulDcG7g==
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr475325e9.11.1796335827849;
        Thu, 03 Dec 2026 14:10:27 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm97128175e9.15.2026.12.03.14.10.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:10:27 -0800 (PST)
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
 boundary=681bde2c6ba6627d3e365e55d04b1fc92bcde119c5a7a38732be1690580f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 03 Dec 2026 23:10:22 +0100
Message-Id: <DNBFWKOJXRPJ.3J332ARBW4J01@gmail.com>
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
Subject: Re: [PATCH v4 5/7] ntfs: switch from flags to xflags in
 ntfs_fileattr_get/set()
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-6-koray.fra@gmail.com>
 <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>
In-Reply-To: <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>

--681bde2c6ba6627d3e365e55d04b1fc92bcde119c5a7a38732be1690580f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 6:03 PM CET, Amir Goldstein wrote:
> On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
>> xflags instead of FS_*_FL flags.
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
>>  1 file changed, 22 insertions(+), 22 deletions(-)
>>
>> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
>> index 50be49f4c913..ca088e7d636b 100644
>> --- a/fs/ntfs/file.c
>> +++ b/fs/ntfs/file.c
>> @@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struc=
t file_kattr *fa)
>>  {
>>         struct inode *vi =3D d_inode(dentry);
>>         struct ntfs_inode *ni =3D NTFS_I(vi);
>> -       u32 flags =3D 0;
>> +       u32 xflags =3D 0;
>>
>>         if (NVolShutdown(ni->vol))
>>                 return -EIO;
>>
>>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
>> -               flags |=3D FS_COMPR_FL;
>> +               xflags |=3D FS_XFLAG_COMPR;
>>         if (NInoEncrypted(ni))
>> -               flags |=3D FS_ENCRYPT_FL;
>> +               xflags |=3D FS_XFLAG_ENCRYPT;
>>         if (vi->i_flags & S_IMMUTABLE)
>> -               flags |=3D FS_IMMUTABLE_FL;
>> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>>         if (vi->i_flags & S_APPEND)
>> -               flags |=3D FS_APPEND_FL;
>> +               xflags |=3D FS_XFLAG_APPEND;
>>         if (vi->i_flags & S_NOATIME)
>> -               flags |=3D FS_NOATIME_FL;
>> +               xflags |=3D FS_XFLAG_NOATIME;
>>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
>> -               flags |=3D FS_NODUMP_FL;
>> +               xflags |=3D FS_XFLAG_NODUMP;
>>         if (!NVolCaseSensitive(ni->vol))
>> -               flags |=3D FS_CASEFOLD_FL;
>> +               xflags |=3D FS_XFLAG_CASEFOLD;
>>
>> -       fileattr_fill_flags(fa, flags);
>> +       fileattr_fill_xflags(fa, xflags);
>>         return 0;
>>  }
>>
>> @@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>>  {
>>         struct inode *vi =3D d_inode(dentry);
>>         struct ntfs_inode *ni =3D NTFS_I(vi);
>> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
>> -                     FS_NOATIME_FL;
>> +       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_=
NODUMP |
>> +                     FS_XFLAG_NOATIME;
>>         u32 readonly =3D 0;
>>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>>         unsigned int new_fl =3D 0;
>> @@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idma=
p, struct dentry *dentry,
>>         if (err)
>>                 return err;
>>
>> -       if (fileattr_has_fsx(fa))
>> +       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>>                 return -EOPNOTSUPP;
>
> This open coding is ugly see my comment in patch 6 about
> fileattr_has_unsupported_fsx_flags().

Right, so this was the reason to introduce the helper and then change it
in the patch after, I forgot and the robot didn't notice it :(

>>
>>         /* chattr passes the unchanged read-only flags back to us too. *=
/
>>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
>> -               readonly |=3D FS_COMPR_FL;
>> +               readonly |=3D FS_XFLAG_COMPR;
>>         if (NInoEncrypted(ni))
>> -               readonly |=3D FS_ENCRYPT_FL;
>> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
>> +               readonly |=3D FS_XFLAG_ENCRYPT;
>> +       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT))
>>                 return -EOPNOTSUPP;
>
> There is a mid series regression here, which is fixed by patch 6:
>
> Setting xflags for compressed files fails with EOPNOTSUPP
> because vfs clear COMPR and ntfs does not allow clearing COMPR
> on compressed files.
>
> There is already a regression in patch 4 for encrypted files.
> vfs clears ENCRYPT and ntfs does not allow this.
>
> AKAICS, ntfs is the only filesystem that enforces those restrictions
> so it is the only filesystem regressed by patch 4.
>
> The fix is to include in patch 4 the fix to ntfs:
>
>          /* chattr passes the unchanged read-only flags back to us too. *=
/
>         if (fa->flags_valid &&
>             ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
>                 return -EOPNOTSUPP;
>
> The if (fa->flags_valid && stays in patch 5 and goes away in patch 6.

Ah, thank you, I'll investigate and include it in v5.

Thanks,
koraynilay

> Thanks,
> Amir.



--681bde2c6ba6627d3e365e55d04b1fc92bcde119c5a7a38732be1690580f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxHozgAKCRDmj22qf5IG
XEN7AP9Cxev3Jw9jNIjhGlTFG7TocA5qbrM7HLJvAcjs4N2QEQD/Vi7qn0JLBYZI
Bg0Hep3bs46MsA3IW/pWw+CP8eV3wgI=
=EKXm
-----END PGP SIGNATURE-----

--681bde2c6ba6627d3e365e55d04b1fc92bcde119c5a7a38732be1690580f--
