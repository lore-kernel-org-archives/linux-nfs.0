Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073912;
	b=Z7i9o5jvgO/XpWppcmlhDZJ+NfEyuFxmZrQsi4+2PElepRtVJZEpYrC7eEDiUt5NWh9o
	 PIjdJ80sU9NoVvGv5DR+8m5iqcREDSnRjCsxA4xV/ZsF6wuSzXvi4Se4m8oEnjqYaaDmd
	 r7CLhiKTLGqqeT2T2AAlYD8/wuYNvxL4r+YXXQHAw/TkWNHSH+NMMelbyTL8cjgDV18MV
	 SJo8E7R/NMoukx4HoKucAYXdUPanbbOXU/K/Opmm3D4NhbNfjN4zbaJJPumtIEqTPVcfx
	 CgYfdtK3qBTIUmkt/FtvZdkvw8RX9k7lnEPurOGjm11pJFmYRDoWcJA6w2qc9LA1c9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=2e/D5bfTuQoMxtHuS0/us4lflbrQtqZ+zs8iKnnkTNc=;
	b=1Hv0yR9coGXziMIgvImfC1hCIchqlsg8J4lVRrY/0erSEU1iJAO4uh48s8ha7gzmkogj
	 A67+vUsOD94kCjcIG9hayKY2Fj0e8zzweLEZJFIvhvImv00yAjaimOyK+P8lcMESzqJoR
	 +oU4T3fudG8JluFqfyAvJTzbNGwR2GBzsm4cgtdDgyAYLZdeBYLLBaQNk4Z0NJ550UNeH
	 s9W7bo7kBDpcjy4GaIdGAxLCaN5F9MS7/wM6lb40dMsdnCW07uIdO9ppJJRGUw84T4WMJ
	 zmw4fYiwxVyDIe/Wt7akkqqLlTcWYRaE0ZGegGWlJfVmNInaOCk30Vf8EwGFmVT6E5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfadxlUC;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5A3606A325
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 21:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5A3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfadxlUC
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so5856727f8f.0
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 13:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073911; x=1796678711; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2e/D5bfTuQoMxtHuS0/us4lflbrQtqZ+zs8iKnnkTNc=;
        b=lfadxlUCOON9QHWHYUN2eWrSee2IV9KqdhyIs6IICD6VJb4hL0GmaTt4IAWhz8q0py
         weFPmY9RW0HLemWkxngMB5xCAY9Es08mOvjZ8F82Qovk9jftGlctrezNgorAST4BCAtv
         A9kYffx6ZGmSx5xOYSbpmN/y3O43jTIY1w0CMtXsp4VmM8JSQEJowCnzp+27232Fh2/H
         p0ViQ0ao+icAV+3bjbOQhT+Br9Fgtu3uw3YhXdE9k9JxyrNSU6Qav++sco4eUWqwQoCa
         ScJmIKKfhfyjJHmcfXPsPa/LwVBzZZhPXdxtg0GG+7crt/LdTluV9YLvbs/oHffVjCMV
         oiqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073911; x=1796678711;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2e/D5bfTuQoMxtHuS0/us4lflbrQtqZ+zs8iKnnkTNc=;
        b=sWbbVXEYxFxWjl49plaQhai0PEQ4XpNMhbyt6hCYK6F3Pj1DBVF63lbmuOIMIBoule
         h74vRaXEmqz4+8pPMPPSFP30/rTG1ejwTARY/zn6rDV+qxrL2CAYIN6WY3Voq24FT7sH
         7ZMLBC0MDKBxvrc9ZSdywqGYmEi4y0H18Gyt7K3uTf6fEuSr0qA9fvlj/WRNi/2Ln9kn
         xp6DPyy84ojQntHgiPVhnQIlbCcs8b+HARtguSjfCnkYn3aXFY/Tvi4Nyb46h0gZzfK8
         FeqNW1hE5MspLf/SxLshzTH2vUg02/QgSZlq/BfnckrEN93jg4zt8sNDGOHmt3n5oKnv
         lfDw==
X-Forwarded-Encrypted: i=1; AL+hErE44On/+0YSuAjXMO/RocWN/8i+D1hAWBVcoiEH4iO+gZXUIBY9nEYlKdqXFGEXTxU7HLzdRauVvhI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PkVpL2oSlshFRdFsErKuXXH0zwXAYW9zy+dOi2VthSS5grc0z
	s4jZ5h4xJfbrWd1IgTfMakIPBuamixZwnadn5XX3y+GiWYkP9QMjzpJM
X-Gm-Gg: AZFdTZdPK/jnXpW+pAaOBIRXl0XkbUtlQpH9zCmEf/yImLkwRKWp4/sQJlkigtDJojM
	DXO10VsyiAUptLNiLc4G1QWkop0xWD3m69P+e1paiihtaN51nTC0hKc/8GGvGikdrGdtlg4uHGs
	rq1hmeNFQ+GuwbnnBQxhbiUINAbAv+vC7ABurVGsjArarGl0jmpdW2SrJCJIdzDC2h+t8aJf9PJ
	hm4Nne+K+8fgVrxA5E6XFq9p2470pCdDF58C59KUSzd4MMbpPxXY8JQAp7BiWoIDYG7Jf5VU49V
	KdYz0VAAyhyUpBHOBYUdnGaSonb3ZHh/zqpwOJIcrnxQFivKC5iiRv5cztFSCxNRCSIe4hOjW3U
	rtT1z9PY3QTpBtxeMD6jsd5mk0lROWLToYoWhZiPgBUTHEtGEBs7XRvrfwLtIA1jgfpNeTLQ6by
	IewW/qZoxTFZX2wFVcMfkbai0fZJLUicP8szY/sXMeIun7NSREr73/AX5IXy9HFzE8mKbHpFqUM
	J/gh5SNK9osAxlCnGUo7iXA4SfKZ88MmHwi0heHCvHt2yvEXVhVqVTzpNFdy/nM6DmhcoQ5/xGm
	8i1nox1GtAeGdw/cHW2LP1DMPg==
X-Received: by 2002:a5d:5f91:0:b0:48d:f4ea:49c9 with SMTP id ffacd0b85a97d-4abb84071c2mr66294139f8f.54.1796073910481;
        Mon, 30 Nov 2026 13:25:10 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm62111594f8f.25.2026.11.30.13.25.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:25:09 -0800 (PST)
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
 boundary=2c9925415dff7772f4334fab411b7f45b129f5eaa9712ab764cbefd7cc2d;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 22:25:05 +0100
Message-Id: <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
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
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
 <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com>
 <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
 <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
In-Reply-To: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>

--2c9925415dff7772f4334fab411b7f45b129f5eaa9712ab764cbefd7cc2d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 10:04 PM CET, Amir Goldstein wrote:
> On Mon, Nov 30, 2026 at 6:22=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
> ...
>> >> >>>
>> >> >>> For PROJID, personally it could also just be put in FS_XFLAGS_MAS=
K, my
>> >> >>> concern is that it may break programs, even tho fsx_xflags is alr=
eady
>> >> >>> expected to grow (as per your 276e136bff7e ("fs: prepare for exte=
nding
>> >> >>> file_get/setattr()")).
>> >> >>>
>> >> >>
>> >> >> I am too concerned that this would break programs.
>> >> >
>> >> > Hmm, I'll ask the robot a bit about solutions to this, but...
>> >> > what about adding an exception for PROJID that it must never be set=
 in
>> >> > fsx_xflags and only used in rw_mask (so for chattr -p)?
>> >> >
>> >
>> > I don't think this is the answer. Let's see what the bot has to offer.
>>
>> So the bot said that keeping PROJID outside of FS_FILE_ATTR_XFLAGS_MASK
>
> Don't you mean the other way around?
>
> PROJID is in FS_FILE_ATTR_XFLAGS_MASK and not in
> FS_XFLAGS_FSXATTR_MASK?

Ah yes, typo.

>> is the best solution, and suggested adding
>>
>> #define FS_XFLAGS_FSXATTR_RW_MASK \
>>         ((FS_XFLAGS_FSXATTR_MASK & ~FS_XFLAG_RDONLY_MASK) | FS_XFLAG_PRO=
JID)
>>
>> to be used in the code/docs.
>> I'm not sure this is the best, but it would simplify reading the code.
>>
>
> This is exactly what I was looking for.
> PROJID is only singled out in one place (here) when defining the macro
> and a comment above the macro explains why.
> From this point on the macro describes a trait, which has a very clear
> meaning, without mentioning any specific flag.
>
> Good job, bot ;)

Yes, though, when trying to change the current code to use it, I'm not
liking the name too much, since it seems like it's a subset of
FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
FS_XFLAGS_FSXATTR_MASK does not include PROJID.

>> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (and
>> so also FS_XFLAGS_FSXATTR_RW)
>
> This reduces readability considerably IMO.
> There needs to be a clear separation between the
> flag macros and the flag collection macros (traits if you will).

Hmm, fair, I proposed this change because the names are getting a bit
long and formatting the code is harder, also they have FLAG*S* that can
indicate it's a collection, but that's easily missable (and indeed, I
can never remember if it's FS_XFLAG_MASK or FS_XFLAGS_MASK, one more
reason removing the _MASK may be beneficial, at least to me lol).

>> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
>> FS_FILE_ATTR_MASK, so it's not too long.
>
> Losing the FS_XFLAGS_ prefix is not good IMO.
> I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
> to be consistent with the rest of the collection/trait macros.

Hmm, right, FS_XFLAGS_FILEATTR_MASK does indeed look better, though it
is getting a bit hard to distinguish between them when they have such a
long prefix.

FS_*_FL are easier to read.
Actually, could we maybe do something like FSX_ as prefix, if the FS_
prefix is not that important?

FSX_IMMUTABLE
FSX_PROJID

FSX_RDONLY_MASK
FSX_FSXATTR_MASK
FSX_FILEATTR_MASK

or if FS_ is important:

FS_FSX_IMMUTABLE
FS_FSX_PROJID

FS_FSX_RDONLY_MASK
FS_FSX_FSXATTR_MASK
FS_FSX_FILEATTR_MASK

or maybe?

FS_XFL_IMMUTABLE
FS_XFL_PROJID

FS_XFL_RDONLY_MASK
FS_XFL_FSXATTR_MASK
FS_XFL_FILEATTR_MASK

or something else that is shorter, idk.

>>
>> And at this point, we should consider all _MASKs to be frozen and only
>> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
>> flags.
>
> This is something that we can definitely document as a guideline -
> use the latest v1 syscall uapi for new flags, with the exception of
> xflags for existing FS_*_FL flags.

Yes.

> However, a filesystem can only report a new flag after it has opted into
> masks,

Report as RW or as RO?

Since for RO reporting it doesn't need to, it just needs to do that for
get (and actually, only for the wanted xflag, it probably doesn't even
need to report all its xflags in rw/ro masks apart from e.g. MAYSHARE...
or maybe not even in the masks, since on the set path vfs treats it as a
"legacy RMW"/VER0 filesystem).

> so if a new flag requires converting many filesystems,
> it may not be realistic to maintain the freeze rule.
>
> Hopefully, the work on the may-share flag came just at the right time
> to allow for the ro_mask exception, so observing the guideline for
> new read-only flags seems doable.

Yes, MAYSHARE for testing read-only, BTIME for testing read-write (and
read-only).

>
>>
>> so:
>>
>> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
>> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
>>
>> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
>> (MAYSHARE, BTIME, ...).
>>
>
> Yes, it sounds like we are converging :)

Yes, though that has been my thinking since the first time I wrote
"FS_FILE_ATTR_MASK" for the ptime patch :D

>> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
>> > FS_XFLAGS_FSXATTR_MASK?
>> > Is there more to it than that?
>>
>> Currently it's set like this, and there shouldn't be anything more to
>> it.
>>
>
> Nice. Looking forward to v4.
> I hope I have some time to rest before, but probably not :)

I should take >=3D 1 breaks too instead of working on this when I'm not
doing other stuff, but I already know I won't :)

Thanks,
koraynilay

> Thanks,
> Amir.

--2c9925415dff7772f4334fab411b7f45b129f5eaa9712ab764cbefd7cc2d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw3psQAKCRDmj22qf5IG
XIzQAP9RwvTfFqD/Q7o2WiUmFjxXFiRDdSY66rdR5ZXKQy3CQAEAxkslbqkQgKA/
CRayT74v8iH+6va61QhLpiuArp8Bnw8=
=0OOI
-----END PGP SIGNATURE-----

--2c9925415dff7772f4334fab411b7f45b129f5eaa9712ab764cbefd7cc2d--
