Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796072687;
	b=PSgh9i4DiMpVVhGQHZ4w++BHj5HbZYbO4DvTu7Z7ZNQBI759Ico+CT0eLaaIGlode6gW
	 XLzfTP9G352g8VEoTgl5p4u7pFgZS9xTlNbEbbkLdg65IECTq0edxesLvHnuc12QRRSvC
	 90d4cxzKah3EFjLaxdNrpcPDq0HHdNUSesUNPVKz3C+zSa6TpOUl2JnJZip+/CY54zLsi
	 XdAg82N5DkgVgTf0v+bofjiVpy+Ij2MOdTUkWv3HZCOVm/BzHu1IFUTcoBd5KtieV9Z5u
	 gncZrMHyTEW03GbFmD3m/tpo3kQ/ZvnkervPSPTIfSE2i20Ei3g2XpboHg4VYBuaN1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
	b=lXn2kIfr+p+HSFDxhF/5aSNnw12YUYyYdFoQvxhLS70Ze3nnWoz2sh5ADmInwLPGKrHb
	 eGRtnDvt+GZDPONztUhyinWK/EHQHrpoy+nKQAa/LyWW4IKWABBHzFdL97hmmb/ftHWun
	 aFI58brzn9I0nlPBQ7aawnFtWMQU14iQhYxXXwZ7kMd5LdYM7A5OtojvLomsNdj+eGcg9
	 i4e/cwU6zBhr+HEXje2ChWZLONdwIdEAO7yKp6XGViluztHBdIZTNVo3qJr42tuvq5JYY
	 RElUGybg467gjaF1UHn80mWQHKIpIz1tZdVFRIbNAPJZj5gT3MyObltG7r1581JYNuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4jrY7ya;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4E2606A331
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 21:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4E2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4jrY7ya
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so11225706a12.0
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 13:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796072685; cv=none;
        d=google.com; s=arc-20260327;
        b=lTJLBcbnTdaHZF87sTG1k9uRzB6lSEuLQ6QMkwkdxEXBZIGRGZMstK/oKFj4Q4ZdvL
         BkzUWSZrcrcVFhk5+kiWn+ORTra5Gyahl92mWVaAM6ws8OQEp1GmkivhvHNLUlv7MvFd
         w5vyu+kzpqRJQO8okNwWYNl3YC4vr19QOXPZzF2/vWjdk7pPaSUx4wbRZyitrcDJgqYz
         PY8GEH4e+PN34F1IwG/iYLlh2Cahs3sOJ8bG+Rq4k2UnV9isU9Oxgtkd0ovidJEheXcl
         jZJMx9qA+biPmkmZiyTd2IDfn5Lec5wvcTkx2zHOdMKxTOOyUycFExU5cUbzWtlcSzG+
         Usnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        fh=H3UFVi0DgN5jfYt9GoAJHCjC2Jm8qZ2nrjpM9RAmroc=;
        b=Fkg5/Om5FgFvClkZwaElovPAnc6l7cCMffVwb2aojdDyAZcEuROoIZQOS3l3I/MffY
         13WIM/44dp1gO/6R8FVkPZQmnecmBCgcfD6Ke7OSeaHdLKQgohRcta+X6SwmlqoB1s7e
         /Jtb4ItODJtTWuVUkjbAJSIJIgp/g1Jau0vvRkKB6BZRvF6dZPxJmOUGJRtSXVS+D8rQ
         hcZfz8PhdNbJwW5JrV+n5RtQe+kJQIVay61PNOdt2dObKkIXt2r6pUOK5+wpec92mQs4
         WSdoqHaUXYpCCmhCpBegFjiZ8xsmJapR2USUvPlbBlSmvj+vbTqWpOq1yUoA86E+4Kz/
         bHlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796072685; x=1796677485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        b=O4jrY7yakYszGdUx/W6hxVuUlKfdK+OJQFN+ndvpzBnHGuzuvMf8GrxPGDCl3TOJ4N
         0Mdq3m070WUPt+V+eTl8/KLQDJpTx6AOilTDKerzvUZ0K3+ZpCHW9sVftRsjiA6o4naz
         iLuh58jFe9C/CJT+thVL0YGMTsA6SNHt9lNQGaW8zKKVM04JMiJBTKHa4lPRIGtKuHSE
         RkvcrtBhiv4CLPFW/Z1mH6ttHfT4xu4+S/mHjhzms8EbWcthR2TaNkcU2+oZQVgtMRmg
         yQmeMNVAV80/raPi/XR19ZI3d8tK+AC2kN9N5pBOSdCb30/OeILMcYQl/TMd9DS6u3jm
         +4mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796072685; x=1796677485;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        b=FxZZ07sHEDPiIIFIcscNwZAgalSRgyG/OOoxaGKd3E+FUPzSpgWMjMy2rWdGRE0fi0
         +dG1Zz4yG0f3JjYXVfDG+CQMXq6MObXRW9FsxT3xiQJJ2HftMYuZDTuaOSwbBtATlakK
         oA61PxloPaDR3AS7c7jjOrw8t0NB8yJno7/0FW1+kQXezJ9fFSFW/pZu/xWt87MWn0oW
         0NWjhDh5zARj4C4zWCBqFOwVK1AuMDqVHf6+S/fW2YUSSJjIprFHVYkoxzTx4jSfcsEL
         /XWgwLWOOx7QtLq1q/VAmDBjm+n45UdsPo8391INd7nqeQya7LhUD8AUWInE0BnpXaHD
         Oriw==
X-Forwarded-Encrypted: i=1; AL+hErGcIGyxlKa1HE5jtMMOtp6aZoCuoKw6aHLS0ntFLE82/FAGYFzcxX+AT4y7idgbemDxQQgqjNP6t1g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UE4sutrg0z1A6Xi+uKERC/TwiqkB65atSKa5GrKdx6YOJYXPj
	kCPZP9KVp4sd2hYRd58ThHgnpmqp4VoIUcnA30B0hYyNX8J1D3w5HiOJcueaP24bE6YwoIU++8s
	5Dg7i4VDdLkabggwiOwbxy2ny/snjYds=
X-Gm-Gg: AZFdTZdGqTWJP0ZwWcDoNKXGSDtcwKoMVRDlol5NG2IoaFSzXXdvVyYAtUJ/XW0afXR
	Mo/BJs8y5AWl0LL0sEkfihYCb0UJD58CLapbX6XexoLt/ChIdl12Pte321p1kkbgs6NHKIsVsCr
	UBLhEmRFatpS8+VOKmdaPDFpLdu9PBuvl5A7qQRMh7M3cjDe/CQxXzgBK0HyU16jVrKHf8UTifN
	Hj+BJRJhqOsVb9QPQ5by7c3zcRl4+M1Cr87292Wdcg1E8bMwaGMniFoswpNMMnek7Zhl6kC2zgT
	rDvr3ssTr97UzSZ9f2UVTbesztikFSulvgitU8vEQMv++1peNScgPuMoc17IJZzHdpZRDUSkWkJ
	gadGDnvC125cS30/BDl2h6M/h3nh7PxXxYMApvffTLzvtMOll8AEfp/AT/v0u72VuhVchiw==
X-Received: by 2002:a05:6402:42c7:b0:6ba:bdfe:e46e with SMTP id
 4fb4d7f45d1cf-6babdfee623mr17967235a12.44.1796072685313; Mon, 30 Nov 2026
 13:04:45 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com> <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com> <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com> <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
In-Reply-To: <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 22:04:33 +0100
X-Gm-Features: Aa3M54oM4FVK_jlgEZpzwsMu3Hf5id-wXwtWl2sRd7yfV_963rQO7N_K2Z5jRbI
Message-ID: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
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

On Mon, Nov 30, 2026 at 6:22=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
...
> >> >>>
> >> >>> For PROJID, personally it could also just be put in FS_XFLAGS_MASK=
, my
> >> >>> concern is that it may break programs, even tho fsx_xflags is alre=
ady
> >> >>> expected to grow (as per your 276e136bff7e ("fs: prepare for exten=
ding
> >> >>> file_get/setattr()")).
> >> >>>
> >> >>
> >> >> I am too concerned that this would break programs.
> >> >
> >> > Hmm, I'll ask the robot a bit about solutions to this, but...
> >> > what about adding an exception for PROJID that it must never be set =
in
> >> > fsx_xflags and only used in rw_mask (so for chattr -p)?
> >> >
> >
> > I don't think this is the answer. Let's see what the bot has to offer.
>
> So the bot said that keeping PROJID outside of FS_FILE_ATTR_XFLAGS_MASK

Don't you mean the other way around?

PROJID is in FS_FILE_ATTR_XFLAGS_MASK and not in
FS_XFLAGS_FSXATTR_MASK?

> is the best solution, and suggested adding
>
> #define FS_XFLAGS_FSXATTR_RW_MASK \
>         ((FS_XFLAGS_FSXATTR_MASK & ~FS_XFLAG_RDONLY_MASK) | FS_XFLAG_PROJ=
ID)
>
> to be used in the code/docs.
> I'm not sure this is the best, but it would simplify reading the code.
>

This is exactly what I was looking for.
PROJID is only singled out in one place (here) when defining the macro
and a comment above the macro explains why.
From this point on the macro describes a trait, which has a very clear
meaning, without mentioning any specific flag.

Good job, bot ;)

> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (and
> so also FS_XFLAGS_FSXATTR_RW)

This reduces readability considerably IMO.
There needs to be a clear separation between the
flag macros and the flag collection macros (traits if you will).

> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
> FS_FILE_ATTR_MASK, so it's not too long.

Losing the FS_XFLAGS_ prefix is not good IMO.
I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
to be consistent with the rest of the collection/trait macros.

>
> And at this point, we should consider all _MASKs to be frozen and only
> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
> flags.

This is something that we can definitely document as a guideline -
use the latest v1 syscall uapi for new flags, with the exception of
xflags for existing FS_*_FL flags.

However, a filesystem can only report a new flag after it has opted into
masks, so if a new flag requires converting many filesystems,
it may not be realistic to maintain the freeze rule.

Hopefully, the work on the may-share flag came just at the right time
to allow for the ro_mask exception, so observing the guideline for
new read-only flags seems doable.


>
> so:
>
> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
>
> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
> (MAYSHARE, BTIME, ...).
>

Yes, it sounds like we are converging :)

> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
> > FS_XFLAGS_FSXATTR_MASK?
> > Is there more to it than that?
>
> Currently it's set like this, and there shouldn't be anything more to
> it.
>

Nice. Looking forward to v4.
I hope I have some time to rest before, but probably not :)

Thanks,
Amir.
