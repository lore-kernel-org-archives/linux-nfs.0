Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565648;
	b=OIspIIXkT8MuNdC/DUwDBY37ffbShs9UlFte7mPXprzz+KdBhv437aDlS3CxLWh9xXZi
	 CD2yJqxUwb42mGlgdjH1ENVGt9gz4wxjjULXFRQE0epS/Up+rwqQHTDdWyII/9GROT6EF
	 JT/fJ6K5TYUerJHdYzQfs9pjvZCtmgHIk8MB9g8ioO+JKj7ktN+ZXttXl4cTQo0/ww0aB
	 fvjXkUgZKzwpiGAnRR1SIx1QZVEngOssDNQ+8tPW++T2C67IK0JUWbmOVPh0AXocgskRf
	 U8KMGGdaGQEP80tIgnP6hOrwpU08+gK5o+GVOWIBHic2BGLTv4czdo9rdJT7+CIXjQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=wiB98XitgLRNAPJuyw/s8XBOsJdixDuXkQa3P5BCx6Y=;
	b=MFpFBroK5qJLNmCu3bARiCPAT3XzpXQ8HkONej2dUNLoi1W8ted6uWnM0WYPoEqmtR8w
	 uHoDCKMsis3awmAGMdX8TYGcVxyq2k122N+yxZk1Hk5TkNtaOJrWbJa9lXkeFteI4aRnU
	 vR3OF89nG16a6VKLzOxwrolfo/OQx+Zegh2yKMhzBOl58cnh/q5CWy4ChjVM3OwGFrIrL
	 3zG7TVcIv4qaZClr+X3IKLmWyUjzQ8ORe0i8jMoyzA0FRkYM+3KuhwC7dndHf0q9B5rUV
	 aauXO1VutNAW7e04KBp53v8F1Jh1b8+exitgflu3y0Ub6w5DA5lSvzYhWnA0hTQOGEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9N0KBgD;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE180606A333
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 14:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE180606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9N0KBgD
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1955706f8f.1
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 06:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565646; x=1797170446; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wiB98XitgLRNAPJuyw/s8XBOsJdixDuXkQa3P5BCx6Y=;
        b=O9N0KBgDafC/AtF+hRfQOMWwgpucRWQGIaGSHT/fRHIUXNBlrwe/nTIjJrVQszCVl9
         HixYXvkIQvJgzLfVzssyDhYft6XqJ+NN35Pda2Emc5WhXA/zB1e8IRBmUOYFO9u/+GBa
         xSdh2ntpefg5hc2jZMR8C0aVCYGbsMBx/g7R+d3chbZ0L0A1lJr56P3MqlhBZzxUmyxU
         Vtlck0lgZoPOmPJwKd3jGwp93xtI/0tGNP55ZwmfzTOC0L5Ufu/a1sjs2In0qoOr5LfM
         8En4Hn0Z7gL1p3qSfhhzVLwoP7pNyJwHcsruBGtn/m1uTQRkZn6gs+QP+SpWXl/OzAse
         1fhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565646; x=1797170446;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wiB98XitgLRNAPJuyw/s8XBOsJdixDuXkQa3P5BCx6Y=;
        b=afEzLPQSFdoIfpDjAKkQCBplnBPGjSz6Q3nu1ZdJyW2Eafbg4fvHffZa+IPCTIcV9x
         rVhna+jEyeM27A9FUvHBYxmCLL+hW+Y8YTA8I6FIeER1nXDQhGxAZPncYD518cw9EIUO
         dksuN/2rluSj0+6c5kkKFddCeY2mMMEtC8i1/Rfh0uqj7iNY8/O7dYU+yYnIgyrVFsAT
         OZJtjawBgV7uFQQoIjSm6tTvgJ+1YS6ccmAkYZMjbNEJCF6NeNyPQksq37394/PECYL/
         peR7apEkezI/viDb1jNNGOjI9jxKI3k+/cGsXsIaZpHpnbwZoE8Lnh2b7/RqwqgJ+FRU
         pZlQ==
X-Forwarded-Encrypted: i=1; AL+hErG6U+w5ucFw4/RwUlSojwS0+OTY9n/EFESWX0qRft1ulmAC5CNnCufjUx/uliqPSpcBx9hV7jff1jo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5IGZk29TibL77VwProze2YmyUQUuZk1IXpRFitqu7lLCI/9Fn
	RC5ysD02q/NruXUib1Sxp8eMVH2USr1V9PjgFoltQNcQ4Xg6tO8/NUPE
X-Gm-Gg: AZFdTZfl8TC6oa17eQUPPDHEybTXfMknSRua03wGXlin/JwBY/HvnVSeoe69W4kVnJZ
	3KLHs3CPgCiTMeTl7IBbKSYASywMq5khKchcXZvaXnGd+NhjgBRy4lqPLzh0LuPs0wBHenENocV
	XVeVdOhS4a1jjCnsN4n6HOT1fz+R7MBtjhwbVesXKowbtLKBNpQVPFqxkN5/BexrXxtf3FHVpjY
	sELrpg6bEy4/JRMOpo6shoDSHZAaO4OTbjERMkteQDYu1t9x8Vif4hT1EJpc7Gvd7R6uVbMajJ3
	OAcwpuyj7zFeTMD73V6UY/X6L70jqk+sgtdTfC0WUwzug1gYGvAiSHHRvnRlZKMCxMWelpmfq0f
	TSMtvKN4m19/5JlpDmT9yZQN8AStOioCvuEjecPHlj1RzzawtrHR4TBFGUM5IVdN/8g9xBcuFxs
	iHD55Sv5bHFHwbkNDHUXnIt1fWX9mlIq2j+vQ17mEGjaDmsqY41xWRIoJs5Y44xdaawpKcKIhOu
	IeWRg2LUTCPeu+cT+k9EMa0sBNRE3hin0kfrsQQ1yq194RRm0c0A6KAS2UJLVdsAN2yx29HkaQh
	CoLQjwDpRf28w7ic6WaaG9yl0g==
X-Received: by 2002:a05:6000:387:b0:48f:d7cd:a5af with SMTP id ffacd0b85a97d-4d1dcb0ce87mr15625169f8f.0.1796565645736;
        Sun, 06 Dec 2026 06:00:45 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm17760328f8f.52.2026.12.06.06.00.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 06:00:45 -0800 (PST)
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
 boundary=37b7154a0264a50220abeb59f5609eed54eb100af8a986de7394d6e29b44;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 15:00:43 +0100
Message-Id: <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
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
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags
 and refactor projid check
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-5-koray.fra@gmail.com>
 <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
In-Reply-To: <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>

--37b7154a0264a50220abeb59f5609eed54eb100af8a986de7394d6e29b44
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 1:19 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> In preparation for the addition of masks to the fileattr API, switch
>> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
>> xflags and refactor project ID value check to be cleaner.
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>>  1 file changed, 20 insertions(+), 10 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 77e2f1bc22ad..c1a0272f1a83 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 f=
lags)
>>  }
>>  EXPORT_SYMBOL(fileattr_fill_flags);
>>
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
>> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inod=
e,
>>                               const struct file_kattr *old_ma,
>>                               struct file_kattr *fa)
>>  {
>> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXA=
TTR_MASK;
>>         int err;
>>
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
>
> Why is this needed?
> fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
> VFS in all paths,
Right,
> including the masks conversions,
> and fscrypt only cares about a newly set CASEFOLD flag.
> I think this hunk can be dropped and xflags_to_flags() can be introduced
> in the patch that first needs it.

but wouldn't it be better to keep it for consistency, since from now on
set_prepare should only handle xflags, and not rely on the assumption
that flags is kept up to date?

Though since right now it is kept up to date in all paths, we would just
need to be careful in later patches and wait until fscrypt_prepare_setflags
is switched to xflags (?).

Thanks,
koraynilay

> With that changes you may add
>
> Reviewed-by: Amir Goldstein amir73il@gmail.com
>
> Thanks,
> Amir.



--37b7154a0264a50220abeb59f5609eed54eb100af8a986de7394d6e29b44
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxVqiwAKCRDmj22qf5IG
XAkbAP9yy/wdxYJm8RL8AaSE3KCOqL4Ah+1xpSfp4UPHvrbPaQEAu+oPpP2rndCV
e+7naB19G6eAWh4P8XMBa6I8hi6owwc=
=N/UR
-----END PGP SIGNATURE-----

--37b7154a0264a50220abeb59f5609eed54eb100af8a986de7394d6e29b44--
