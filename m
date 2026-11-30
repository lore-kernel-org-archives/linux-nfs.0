Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079294;
	b=p5RGGTOsXq4SOyAykzHjq8oYwM7r4/TE9Nb7QzTg3jPtK7FcectSdjxOY64BlBs4xJBV
	 7c7UrfFfs6Uq/ZKhAVIPp6SR30N+3QlJoTXisO69xGCukFS3gfxwdVj0qAZXSqfCY1MxI
	 edi9ydi/+otw9JEk7JbyNbs+oFw1Qbj7V5Y4c/6WEb/sS5Q2oEv4drWhgBjjW/Dekynrh
	 rN6jMfRaxAkouWdKb+zwHydBgKjsupRv1s8IZCzZr7bT6xpThmNOKsK3VkoBuDXnw0M23
	 ZZDfEcX5cyw+E4Cv6XJKzw4PiQ46bIlK2o37nst30CjoLdAjQjgVgkz/mK8/VKCO5kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
	b=YF6baWihSDuqQGeOQkfUgHNNSVAcCFLWl4yud2deZXH8YjCdo6mB5DV6o4aHubU7hMFg
	 vGTHCSPymCQ/HjEmNc87f9At6hxgTJg8PAcEI5F/LLfVvL93whvmeMIPLuTZRLtTHRtxP
	 dv0dHWs6PGgVF9GJVMrS4iZbT8ESS/ofYYY9xW1opM3kQFO2ugAt94Gh7tS+TIydPyhOY
	 7PhQKPdMOu2u8C62mnZsQT8U4RVG4mraQUdnCja+bQte4JkoPHq8ezNaw+/6TNF9I4W0R
	 EsIi+ag9sgfmhYa34C9fYzVb1YjQph+jv48TABZfVoD/kY3yToPGQrhxeLJ1Fzsz9bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmBbB3HJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8817606A683
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 22:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8817606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmBbB3HJ
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c516a1623d0so1385349366b.2
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 14:54:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796079292; cv=none;
        d=google.com; s=arc-20260327;
        b=O6G3TkE3wXkTCc9V6QSQzCZc99awWzcmRmnZNIlWYUjYJnZxCHqgFO/hvkqwmDeh8B
         XOf+PezEw/OthCAO0EDwtNZIHeq0JYOCQJOQbi//4XU7/gd8t2lx+JkRAc3g90FZKjsf
         n0kT3IUU74pAYbE9cmDgOSuDuSlNk8b0DhRjof6A4ZvbN8iqu9yWgp5SkEwZqj/R582p
         EzYi4ZYbi4cnjXd7yGJa/mfPdam6GgBfbnrT0H/xreaqdpeG/2r23nnGSVZmrt+2+9Ps
         VNhyKjuheKw2Het9nTBjqh5jtHXMPTyFLN6tIG7cx+F714R5vxxQIUWM3tY7AC8pDyt0
         RjlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
        fh=Rpkj/epFXZo/LqkZYPXgaM2FEPqL/y1sq0CTiXVbvTI=;
        b=B7LT4N9p1n1Z+AKZbwbi4zLjz+mke8zaIi/46GaK+6keRHAfEgJ4sNdK6SfCgpL7wH
         /2dU5aiviofz6vJYrKjDCiq8ASy+9UbHySB80ZZqR+TH9ZFH4VAnjalhUEb1KUNmzAS/
         WWgh70m4ZmoJVhUIPCvAY9adHv0Ld6nNCtvI3uTw78IArPU6ZlXqFJebITJzo8OhqtQs
         glyVdlJtshH3lGHUDAWx0f1rZXm5kkKhcJrOzYLMNFYRFaw0vZsVcP+zIW/85b01Z7EM
         VAfynnlOa6zRrFBBaD3dqQUVho9zNweISnId1qV5gs7KZRdGLpWJJRpx+JGwDOcDBHV/
         8stA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796079292; x=1796684092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
        b=GmBbB3HJMRVwA6lfhef6qNXeaK5NmcsCkqdCMkKW0rOCrfQRSXqKfPbmOX8jzTYh6a
         f0yAL8w+D+pmF8nBh5jNO442VZquBvL317turi5ectpyFRyDhHcTq+ZE/ig2OUhDp30m
         tKtaJzHLZ3bBQwgzulGhxT8l2j8+lM0hJdWbTpE1Fe2sHXqGWHmjRZSHB/sW+syXXilT
         nM5oHiiavlIvxqtwhI+iqJfUxLRaUPu/gosDUuxPFWl/qesG/1dUspNL+EdTjn/3bC/g
         F1p1dTnihw2hIJfRztanZGHdY3u1od0iUirNfko6aKVJE0xlLlwi1AId16ctfFfq1vV4
         sKDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079292; x=1796684092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
        b=1gfnVMqwyMes9wBJ5ecfIDP2Yj80U8wu3jUJb8YkItlRpCXAUk+BMWAWrcHqNzOyfu
         yFo9lueVEvQKCDuz/XYoQKYZD+PYOzWO8JyucWKwA8OyiOsZqo3TgMJK3yrHRnD8OdfN
         MPTptnj8OJ7f2yZuD+SZ8ezPHyXGler5yrb0YpTNBJhsZGKG09PTZqC5ifwG6r5UaaGx
         H+d4wv+073RqnwZ6owqCSCmgLnrvBSU8O045tPF/0ZghEBYOqgS0bwlTnsdVxZoPMiKe
         v0bWEZj51+iTFNG76IZFF1bhyhSHlRlL9VvCExGhDj6AC5dkLrjssOpTlVvIn1P5Bn3f
         xKyw==
X-Forwarded-Encrypted: i=1; AL+hErE3SOhKjAyJBFTKDkRS7vEKB+GGxS5JT7sbfwJR0ZNVuvVoKoC3eGqRRgWvVwgGhUtIjrnXuo6fkbA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zYwJshX4NPk6YIW5nSTthD1oVAToiPxxErMOLjx4w0MeMI/an
	MwWaWteAC39Z/XKOzIp2Bpy2SwscMy9K49OGBSLcB9x2LcyTENC1+/mrcNFWmi8QY3q/PcU4M9s
	GsOGw+uwpdIE8LYGydnuglcoqAeEcUR8=
X-Gm-Gg: AZFdTZeUpFcojY2xWH+mdVYL/lYIN+7k0UDflQ2QcMi2koyny/4rpU1awpYa2+Wapk1
	Zlqt3G22i0PVGahSmEihXZwV4L7Pf6Scs2PXyqI65ejfrylPALoldYxjFjWP4qqHXZ/yBnjmLT9
	inCIBZEnkTQHlxy8uEugGPcluKvuP/sORYR5MJUvTuex68PU7CFFAk46kwtCAY+vLhkfs82viCx
	WJ2wEfeIdHvVZSY8r/xh1oh7YGaUBP5sntF5hwt8OOTSyncR0I8/dSaoJJUHB9tQEiiVjJhxMFr
	3F2XUui/ScUgKRTGhDVbIKypSaGJ+9NoROfPg3P06chFUwy4RniSdCvNDsda4kHuTU5uRoylfCC
	EsQyzDXxa0Pm+cEWTO3Wsv2rFuL1gtnwtu4nI6aezZlzYLhay6zs7A8eDlv5o94W4yeBhsMY=
X-Received: by 2002:a05:6402:51cd:b0:6ba:447c:5b72 with SMTP id
 4fb4d7f45d1cf-6ba447c66f8mr27050251a12.38.1796079291793; Mon, 30 Nov 2026
 14:54:51 -0800 (PST)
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
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
In-Reply-To: <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 23:54:40 +0100
X-Gm-Features: Aa3M54ptkYMJdJjIm30oaJNzEmSQOQChD3fCf7mzObyQ4OaqWkETs615wRWFFD0
Message-ID: <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>
...

> > This is exactly what I was looking for.
> > PROJID is only singled out in one place (here) when defining the macro
> > and a comment above the macro explains why.
> > From this point on the macro describes a trait, which has a very clear
> > meaning, without mentioning any specific flag.
> >
> > Good job, bot ;)
>
> Yes, though, when trying to change the current code to use it, I'm not
> liking the name too much, since it seems like it's a subset of
> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
>

IDK, you can try _[GS]ET_MASK
it's a more accurate description.

> >> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (an=
d
> >> so also FS_XFLAGS_FSXATTR_RW)
> >
> > This reduces readability considerably IMO.
> > There needs to be a clear separation between the
> > flag macros and the flag collection macros (traits if you will).
>
> Hmm, fair, I proposed this change because the names are getting a bit
> long and formatting the code is harder, also they have FLAG*S* that can
> indicate it's a collection, but that's easily missable (and indeed, I
> can never remember if it's FS_XFLAG_MASK or FS_XFLAGS_MASK, one more
> reason removing the _MASK may be beneficial, at least to me lol).
>
> >> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
> >> FS_FILE_ATTR_MASK, so it's not too long.
> >
> > Losing the FS_XFLAGS_ prefix is not good IMO.
> > I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
> > to be consistent with the rest of the collection/trait macros.
>
> Hmm, right, FS_XFLAGS_FILEATTR_MASK does indeed look better, though it
> is getting a bit hard to distinguish between them when they have such a
> long prefix.
>
> FS_*_FL are easier to read.
> Actually, could we maybe do something like FSX_ as prefix, if the FS_
> prefix is not that important?

It's not that important, but..

>
> FSX_IMMUTABLE

This is in the uapi and changing them in kernel will be a lot of churn

> FSX_PROJID
>
> FSX_RDONLY_MASK
> FSX_FSXATTR_MASK
> FSX_FILEATTR_MASK

Those are fine by me

>
> or if FS_ is important:
>
> FS_FSX_IMMUTABLE
> FS_FSX_PROJID

Those not for same reason

>
> FS_FSX_RDONLY_MASK
> FS_FSX_FSXATTR_MASK
> FS_FSX_FILEATTR_MASK

Those fine

>
> or maybe?
>
> FS_XFL_IMMUTABLE
> FS_XFL_PROJID
>
> FS_XFL_RDONLY_MASK
> FS_XFL_FSXATTR_MASK
> FS_XFL_FILEATTR_MASK

Those are worse than all of the above IMO

>
> or something else that is shorter, idk.
>
> >>
> >> And at this point, we should consider all _MASKs to be frozen and only
> >> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
> >> flags.
> >
> > This is something that we can definitely document as a guideline -
> > use the latest v1 syscall uapi for new flags, with the exception of
> > xflags for existing FS_*_FL flags.
>
> Yes.
>
> > However, a filesystem can only report a new flag after it has opted int=
o
> > masks,
>
> Report as RW or as RO?
>
> Since for RO reporting it doesn't need to, it just needs to do that for
> get (and actually, only for the wanted xflag, it probably doesn't even
> need to report all its xflags in rw/ro masks apart from e.g. MAYSHARE...
> or maybe not even in the masks, since on the set path vfs treats it as a
> "legacy RMW"/VER0 filesystem).
>

Whatever guideline you write - if it makes sense its good,

> > so if a new flag requires converting many filesystems,
> > it may not be realistic to maintain the freeze rule.
> >
> > Hopefully, the work on the may-share flag came just at the right time
> > to allow for the ro_mask exception, so observing the guideline for
> > new read-only flags seems doable.
>
> Yes, MAYSHARE for testing read-only, BTIME for testing read-write (and
> read-only).
>
> >
> >>
> >> so:
> >>
> >> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
> >> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
> >>
> >> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
> >> (MAYSHARE, BTIME, ...).
> >>
> >
> > Yes, it sounds like we are converging :)
>
> Yes, though that has been my thinking since the first time I wrote
> "FS_FILE_ATTR_MASK" for the ptime patch :D
>

Yeh this is a tough one
and this is before the patch set got review from a wider audience...
I praise your perseverance.


> >> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
> >> > FS_XFLAGS_FSXATTR_MASK?
> >> > Is there more to it than that?
> >>
> >> Currently it's set like this, and there shouldn't be anything more to
> >> it.
> >>
> >
> > Nice. Looking forward to v4.
> > I hope I have some time to rest before, but probably not :)
>
> I should take >=3D 1 breaks too instead of working on this when I'm not
> doing other stuff, but I already know I won't :)
>

Maybe if there is AI outage you can rest :D

Thanks,
Amir.
