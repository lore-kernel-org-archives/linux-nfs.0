Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156540;
	b=sz8IBxaMHz9KjeHgith5x7Nnpmi6b8YuO6O3x5xx2LCATRCHbt2JKYJwRdyVo9HIJypx
	 RHelBGtOst4XsxjIfsOxUSV4lkNVD5jK0DLSFbtBvY7NhiqH7kfFv3+bDyCaNriFQ1jNz
	 FidSndfvsHsRndMY085Io/jmvZSIGJKEEOz0nwm+oLxmcTiOuWrXIjowlIk0uv6Qaa4PK
	 P6oU/KRSrrMJ4mEvL8QXgfBuqt4DR2FxhNbOBr7mJRFh03BkYQ2glcOFAbtXCaUKwc20D
	 OleurMaGWiJXFOJzs4/lvt7BC1gc1MnmqRdcCHxS9WUUtJAGPqzsF72O60c7IFik4Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
	b=dcIbUbl9ZVU6Fcq37PqDizZIdNhL3rdITNoJXD1OtNM9UgTV5qTAbNTLbQ8ylwU5kSR/
	 /sAXvP4H18mRgkAj8PuvXaZDE9ARbi7Tlkiv3DXW+eZ6N6YPuskq5rcEycL0v4bqv1LFJ
	 LIvldpV6skyV+tKgg026SjnsgM1jLN6LSu+Yehbm9/S5cfNkp+Oh8GbM44n1NJQ+cQeFL
	 ODaiwCOLkFm+gFaMQZuvHTASfvF1NDkj0GUzBUzxLMXBqhQ5LtHXLz2JI+kvtXw50b6X3
	 jSdH4H4J0x7i4P1W4EuLmuc5O3UkGVp0Q2TSgyJDv59XrdydY9OTnz47XiVIakBappw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053DB606A322
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 20:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 053DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so8429416a12.1
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 12:22:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156538; cv=none;
        d=google.com; s=arc-20260327;
        b=ZKBnlhwZuEnJSfyMkDxhDM6vd2PaSPT8o9QmTpEji0LctfiA1tPwUN+LqV9OuPAFUB
         CT3JADMV1o29OmMkYK0yQt56wJ7f0+XaaIO8si8JuTakHqbh9mFrgiPBDWcsMEvWgxPT
         2SEM6lv2+Z8S1YTS2NtuSnlSQv39snWXlVJSEQRqlQhQGackPTI0R0OlXby8r2EY4iwx
         Zx2eFi1ij+b/JyWPOXcSaC8qpLAhoysq1OwqwSq5GW+dUQsULrk8XxwrRhWZ8oJdpIsS
         JHyGxE1xSUgrtovbtX2cgo/uaV34R2szGhLGb3PIlOPM9cHqxjm26/nwIerjYdnrCa3N
         Lc1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        fh=keK08OZ3+rYNSBfAaehXd0pK2h2aLVzawMzPawEmWdo=;
        b=OTuxDr7KcbrK7jGh+bGlmoZLx1GGS+VQT3MwkMSxRUZ1X1yBHndWwYIdBEoQrlt7Yl
         U69A/tnFOx1+9jARS8OoyMTEwgJt9E/STwbBc28v2k2jxWuiHGseLpc2lpP4OPGodat7
         nKL28SFgyp0ehHAnLVspX+7lYkOMoQbmWIix1/GbRc+jt4lgsIJEnP3iTfqRd9Be4Ih0
         STClCcAYppNrViVugpsEX9ZvXs9bvi/5XKdQ/f3hBbgpKt/sT5M8k3EPLc+LbxDfLkJe
         p3RT8Cu1THkAoCQVfA42t2T7I5qWEntcVOXDrIIWa8asKAcTF4ujzdVjV4sdQJ8noODr
         Nwow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156538; x=1796761338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=feHDS44AVqM+7+7glFDNRYVkJZJEpQ73h974LPrnr8enG9HGjhV/x07yKGnPuEseJn
         e649jAeQUK76JSzbVe3PWOIEELOBA/PO3PFyKL1/YIMQszFojiZiR/AOBFE5pHe1y+ti
         rViCdYRdfaDFgFGK2wnZ1VoG7SsY4Cyto8IltsmChh56nwaH3flQ4N2D5xbLDcRPDMxw
         67POoQVFdq1AeCLGb/+os/KCK9Ebh+gw+TlGPKBduWISsvb2Nn+VlR2YrOgejkxSSYow
         xdWAs6IGbc9m79h4R37r3V/rqmqQhp043LkLleT4DJDrLe2oXsgUTPsG/M7KBX5/+QCr
         3dgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156538; x=1796761338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=xu/TL8UrLEaZyEKG9Cp4e1IBxJ+pY8aG+RxIjMmVcB7CuVAjTczKxhviuPJHB/E+La
         Oafos4mCRhPlOo86KgAP9JcVFdl3Sc1CUu6vAwsbJOrBjGpHL6oD6hc4L0vA07gOKmql
         4SLcPm1NAbT3vmnai7DWiw8J01f8J4sI63pkCaM3koFIM5PrwuGX8eIgEV+Cf7+XA8zP
         MQNN9CCG5RsGkBDcdZZvtZkPyToiJxasMcdzVGdN1qCjix8ZRiaSRI16GBSyw7f0ZXjB
         FzdsuZCMtKnPSMbQUQFB/fU73UfLhexahWyuiYhAzseLwBaZBJOSfkKPGwliOFc2w9vi
         Zaww==
X-Forwarded-Encrypted: i=1; AL+hErGKuhZgxqSx1rf91EaUL+Ds9P9mP7eWnoNXJvl5sAFvI0M5yABElWYCTy0B6E0erHDrOCKoyhlbytE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/evkegOIBNarrhz694K9AVeqTWYrVakwWwvuClAbe/D2UWfK4P
	oAv2eIGY1qsdmrB/Y42GFJjmUKhFtEKASpawmPg4tr03YUnUlPnaXP/QQjxymXwidPvEH0ZgJVH
	LardN9NnRh+/NcyuZdH9Bf7Yp4NTNheg=
X-Gm-Gg: AZFdTZcR79IdeXHEjo0D20Yc4OzNb1yEd9yKrSDawx3f0a9deOFVOoEaSfbcpAQTGq3
	1ByE0/mIHq9w8HoMFFpdstJY45CCa29nRefB/HCx1QF7TUDvxajlEuefvYEZ/drRfQYUw3n2Ys4
	8W4GPcslHJ3XYu1v7ivU6+udZOmDSAI/Q5i2in2sHBRu3BXAGS0kesrLjH2ApAtD5HEsa3fy4LP
	bMt7pj9FkPezmo4qPCIrakfpXytJ+EOZNdCbSAru1JtjSgwT4ncy2y0N8Zs/OCWsSx1ThjkV+R1
	PF2XuZ7BISuvyGwZ97SPXjit0jIavxnPrbtLOJoYWAUvDTSXz5ildtjpKGH++OF55AI3s2WMb+p
	D5e/N/OvzIGJONAV7by3Tfx7ZEL6aQZ6nQaBBQ2cTb3Ho/4RfiGJ/+QyzhI2/2RYhIhajBQ==
X-Received: by 2002:a05:6402:13cb:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6ba37ec43e9mr26435670a12.40.1796156538030; Tue, 01 Dec 2026
 12:22:18 -0800 (PST)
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
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com> <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com> <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
 <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
In-Reply-To: <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 21:22:05 +0100
X-Gm-Features: Aa3M54oj-d3LyFAUqnwRz3v0K6CKB5ViQpEOtQPfU_NHy0JGK6AEFsEDF3p4gq4
Message-ID: <CAOQ4uxiyTc1z9HZSAapcmwA-QaZi9FMFBOu5i6D0JU7Cv=G1ig@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
> > On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>
> > ...
> >
> >> > This is exactly what I was looking for.
> >> > PROJID is only singled out in one place (here) when defining the mac=
ro
> >> > and a comment above the macro explains why.
> >> > From this point on the macro describes a trait, which has a very cle=
ar
> >> > meaning, without mentioning any specific flag.
> >> >
> >> > Good job, bot ;)
> >>
> >> Yes, though, when trying to change the current code to use it, I'm not
> >> liking the name too much, since it seems like it's a subset of
> >> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> >> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
> >>
> >
> > IDK, you can try _[GS]ET_MASK
> > it's a more accurate description.
>
> (definition reminder:)
>
> /*
>  * Writable xflags used to check and convert from masked request to unmas=
ked
>  * request.
>  * Includes FS_XFLAG_PROJID because masked requests use it but unmasked
>  * filesystems that support fsx_projid don't know about it (because
>  * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID bit).
>  */

If they don't know about it why don't we strip it?
This comment does not explain this at all.

Let me try:
/*
 * xflags that can be changed on a filesystem that does not support masks.
 * The VFS converts a masked request to an FS_IOC_FSSETXATTR style request
 * for such a filesystem, so these are the writable xflags of that interfac=
e.
 * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID, but it can change the project
 * ID via fsx_projid.  A masked request selects a project ID change with
 * FS_XFLAG_PROJID, so it is allowed here and converted to fsx_projid.
 */
> #define FSX_FSXATTR_SET_MASK \
>         ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>
>
> Which of these do you think is better?
>
> FSX_FSXATTR_SET_MASK
> FSX_SET_MASK
> FSX_UNMASK_CONV_MASK
> FSX_UNMASKED_SET_MASK
> FSX_CONVERT_SET_MASK
> FSX_COMPAT_SET_MASK

FSX_FSXATTR_SET_MASK is ok.
None of the other names make much sense to me.

You could consider FSX_FSXATTR_MODIFIABLE
named after FS_FL_USER_MODIFIABLE.

I don't think it is better than _SET_MASK, but I could live with either.

Thanks,
Amir.
