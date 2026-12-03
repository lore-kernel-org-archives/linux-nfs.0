Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336610;
	b=UG2MtwCZJ/CcfKOA7TXrtS7FRq42tt0emti+XdVxibJDvp3MODbvl9xl1xgOlnzVDQuH
	 3F/6NX+JKK5agCs1kgO0inkFU8CfJiPK5qM94E6SHLkANubE5z8cujWoVgww56/8B+35M
	 aLFnnAz+i/B71uDaieXS7aKSk4Y3uwC8wKFv1qDlvCtusvNgaeuLnjosh/3Nc5nIl7JhT
	 ki4/AW9M1Ou6pXP0WIjFQPApXfQRweglFCthBhdP/j4DqG0I4NtVL5RvNM4LdKpsi8/qf
	 MEO1gVw8tLc5JifKge+zFPOtRVsoa6FVPZHzheNuj4ncGEbmNjJ3ZJ+Kw7zDvIPgrPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:
	 References:In-Reply-To;
	bh=XGn2uOresqLBKUjwAkGRmoQ/E3gBHKExwjgiPJ9IKwg=;
	b=EBEKO1SFUbh3TXRGJw2KoR+xHUw6XUnfbbFYcjNu822eXFGcVVcCidbCOJm2vM1VqfRM
	 EIUTW+Lazk96q2yJCjeyEkeWI9xMwu/8GNm/Rqgf+UYAwdAeKxYKkKpgnYebzBewEVJL2
	 Zjxn8AGQjTPkglV155i1uH2GuEWmDt5aSZYX4UnMuucEFKsQiT++d9vhIy0qZQpmOljgq
	 mldc+gy1djHJDfKqQ3bBGYLU9XD54eZoqAdkEvuI5ce0prFPgEu445CDx4WBzzIwvZHAF
	 L52HFk4HrriTVfPilIt/sPM9gnkDq0nbNvFXaBoNMqLHnjrmu39ciFAbSUWWP+FGynQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDnSoWga;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83A3606A332
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 22:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83A3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDnSoWga
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb606491faso1401285e9.3
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 14:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336608; x=1796941408; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XGn2uOresqLBKUjwAkGRmoQ/E3gBHKExwjgiPJ9IKwg=;
        b=aDnSoWgabMxGBFqTL7kvFMbveKvclFoEAOk72DbHZ4KY+TO4leWyqQr3v+Mv4Sgu1d
         hmqGxmP+OMXmykfhEDbqDb36BIvnslcGlUxFQrZmGaW6vTZrR8OaXeA1YUxS8lG1IlD5
         PK8PtJ9APgeoaaRNrSa2rLtPM6URdY60r5nk8ryAWqSA2SCQrLgqeEImOiK2QTb8tB2b
         T/q+RDOryuxjLISdJJ7yCdp/lelDWi8g/xPGYDLZ3QO7SLnqUF+rX9UW/DzEizuVPDWM
         +6BW3Xeg0ntYLli3pz7d51E4jrkcO4naovag9nzEAfJJUm7cqVnNlR+ZUDk5hbhOwfVD
         69gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336608; x=1796941408;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XGn2uOresqLBKUjwAkGRmoQ/E3gBHKExwjgiPJ9IKwg=;
        b=NFmALRhlKEfxffMEvpjYWlF5bUZG3XYN3dlSaphAjGrtSoPs3Tq9aSGz/MAf333Ych
         VSHYLznzKCyDEinMnMBFvABKliG/L7LH3YSZTcpZtVzbp2bMNTZCiBwHTREU5t7D015Y
         pbWZWfav22ao6hDLay4ByLTtJoqIQVve0JgmOgM5MfQBt0zIeG2l+tWH7vuROPfdgFIn
         oysysfrH2SGEm49vPgkM3bKUhLQ7qtyWxIeblID9IxMBoeMnyaZ91xJtE2P4ES69ZI1A
         mVSN8rtQ1aGyU5NAH9FM7fspar4wPAJYy7h4IDLGSmysGqbTclJI4oKcEjeYwAxz6Z/j
         v9UQ==
X-Forwarded-Encrypted: i=1; AL+hErE9hqz3SzPDSg92DRkZagEdP0gLCPzkL62vANy/FKcM2/vA10R23BXSbY0OV6WFZ8f3aB62oz51Mgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JZJ336YWWgmxv4SJ5Oc0hPn164LA/5W2RE4kYI1WK/zzqX7QZ
	VySACNsKppqnZ/bSe4C6c7ohiyZFbgkA3CdJpWnXbCPLwLWLUXqgWomv
X-Gm-Gg: AZFdTZeVKeU7zfBDPFbk6V+ROhYfWT4aMY8voWnk03q7SbgTLlyXyyZs8leSaLGSjMz
	6OxnEjZId0gVV+kPTKnc89bbvPAmkRQZiCj33AKounsdzeBoOMFkz35r9cG0k57n/xgkoQIWIQR
	uTxzFU7xY9z0g1+W+cK6omVIKl1+9NewJYwOEMHf+l1k93JH/Y0UG5KPP+q7c3oLGBNoiN/aaxl
	bIsDaWO34WhU3qSqN/cZaehCSiZv1r78Wr10HzDcvkCYF0s3ppgV5H+dS5UW5gJDYdszZSAh8hR
	+ZGN5AXG63Jj61g6E9Hq43WHmp80TDBM2+ZegnWC5YfOay5nfpt6grqE8yulc5r2uHgfi4pNhtI
	hzBmd4QTl1KekfoJ02sOZS8/Gj94tJwGfs7nqxrvATX1N5m+bQscfHfYoviqZ/RqI8RS8qN4zys
	6dyw+SPhr7bhmR8nu+1+C32OB3bQ0SpbiSWQrl+IQT8btEPkqCCzU3uDoqwt+q8+KIFWRd3o0QU
	xBX2yQJIAbpq80Vtr2bIKtqXHTHLupuZ4f+MIgPmMK66eRVrEyweqvBTKUja0Rd4ubtvTY1AlN2
	mCQ1tSOMXM2NzRWVPoaAvLhK8w==
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bbeb8eb672mr667115e9.26.1796336608203;
        Thu, 03 Dec 2026 14:23:28 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm6068045e9.0.2026.12.03.14.23.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:23:27 -0800 (PST)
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
 boundary=e7f649bb5b4faa433540f2aff5007873e6a1a00bbd86447a122cbe8ade7c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 03 Dec 2026 23:23:25 +0100
Message-Id: <DNBG6KAH56AT.3SMOI5GZYKW2E@gmail.com>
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
Subject: Re: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr
 API
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>
In-Reply-To: <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>

--e7f649bb5b4faa433540f2aff5007873e6a1a00bbd86447a122cbe8ade7c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 7:10 PM CET, Amir Goldstein wrote:
> On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> This is a follow up patch series stemmed from [1] and [2], splitting the
>> _mask change for the fileattr API into its own separate patch series.
>>
>> The series extends the fileattr API with xflags masks by introducing:
>> - fa_xflags_{rw,ro}_mask fields to struct file_attr
>> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_ma=
sks
>>   selectors to struct file_kattr
>> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>>
>> These masks have the following semantics:
>> - rw_mask:
>>   * for filesystems: advertise which xflags they support changing
>>   * for userspace: specify which xflags it wants to modify
>> - ro_mask:
>>   * for filesystems: advertise which xflags they support only reading
>>   * for userspace: ignored
>>
>> This allows userspace to not have to do a RMW cycle when using the
>> file_[gs]etattr() syscalls, avoiding possible race conditions and
>> simplifying their usage.
>>
>> The series also introduces the missing FS_XFLAG_PROJID flag so that
>> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
>> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
>> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
>> any new xflag (like the one proposed in [2]).
>>
>> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
>> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
>> converted to the new mask API as an example. Old programs will also get
>> these new flags, which should be fine since xflags were made to be
>> expandable.
>>
>> Documentation/filesystems/fileattr.rst explains how this API can be used
>> by both userspace and filesystems along with the various semantics (it
>> doesn't go into *too much* detail though, since that would mean writing
>> the code itself). The rendered page can be found at [4].
>>
>> The series has been tested with custom xfstests [3] (generic/816-835,
>> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
>> quotas and extent size hints), Btrfs, and F2FS.
>> Note: these tests were written by gemini and not manually checked,
>> before sending them upstream (if needed) I'll have to review/rewrite
>> them manually.
>>
>> IMPORTANT NOTE: there are quite a few bugs with overlayfs
>> (generic/832-835 above) when using a masks filesystem, I haven't
>> investigated them deeply yet since I would first need to understand a
>> lot more how overlayfs works, but the robot's report is in [5].
>> A few of them can be fixed with the robot-proposed simple diff at [10],
>> but I haven't investigated much why it works (as I also don't really
>> understand well how overlayfs works yet).
>
> You can ask me ;)
One of the reasons I added the robot report and fix ;)

> These bugs are real. ovl_fileattr_get() reports the real layer's masks
> as its own, so overlayfs gets masked set requests, but ovl_set_protattr()
> treats fa->flags as the full set of flags. For example, chattr +d on an
> append-only file would clear the append-only flag.

Ah ok, I'm gonna have to understand better how overlayfs works though,
right now this basically just goes over my head lol.

> This robot fix [10] is correct:
Nice.
> overlayfs does not support masks on set.
> Please post it as an overlayfs patch in this series, before converting
> ntfs of course.

Ah, ok yeah that makes more sense (I debated whether to include it as a
patch or not, but I would've added it at the end).

Thanks,
koraynilay

> Thanks,
> Amir.



--e7f649bb5b4faa433540f2aff5007873e6a1a00bbd86447a122cbe8ade7c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxHr3QAKCRDmj22qf5IG
XL8rAQC1n+FfqLgimpPsfUo/DopwVgDap8AqAH23nq2Zw6RbagEA9Qza7P5si65k
Yh2IadHn+/IckDFH7AVOI/eUFvoy3Ak=
=krjE
-----END PGP SIGNATURE-----

--e7f649bb5b4faa433540f2aff5007873e6a1a00bbd86447a122cbe8ade7c--
