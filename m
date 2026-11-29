Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795987854;
	b=eG637SLbWGi3M5ze+42j/rv01HLyz0P/QNaraxIPkmo1VkCLXEK2jS9SrZcLD5oD2CGB
	 0fL4lY++hfYUjw5S9b5y3VakqnfkDRO45AK6JDzl/dN4UqoMlinpKK7UMdqpuWITW7Pr9
	 z+KMZ2l5GTAA3cJDnN1XZV2oaE8YzXeuFGRDMB6HgaADsRHb/7XS2FZRaPVy89ZPtDGSW
	 fLZ4He+1uHjzYMnSjywW6fytwvDYj4wd5rgCCn4Dqac0Z5GTZ31mCtFAKsLNeDPPkqqeF
	 AbHIVm2L28xTfl/SBLojn7XHWDOwuM4uqMRtSmBKnyEDk71mSHSOVxV4d/bxcGFUnkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
	b=yQEPUu/LCojz/rkGrvhipNNA5BPSzHSgtx1R+Y0MLqh5eudkS0h7ckl+K3ZkiMjrUNAA
	 Hs1xNhGXf/Y2rhV0PrlQdo4JvvW4wdVIhKdUAVKSg3URno0frtg08DSuDT486Ox2IBfxA
	 AOXXmeqf/TN5FgoBfMXkGXR38z/TvOcnt9xjYIcO9SELz0Ukv4kmWGPeCgn7BZnmWXWf8
	 H3A4bWwHye7TUksP+fi1rwljNZuwgRIweCX2JSH6exTcd0NvKM3O1oEjY9Sb4wgHxxwhj
	 +4rl/aNUe6FBmBW/PlB+SPQ/MUhf1BaZArIFU10j2ApaCu1XLQoCrEueJnwobfiiH+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RJf/lVVI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC7E606A32D
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC7E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJf/lVVI
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so15245483a12.2
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 13:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795987853; cv=none;
        d=google.com; s=arc-20260327;
        b=JP0D9j5PNmkr2CIKwAIKhjFiJNbJlbTXM1Avsd+bjwrVQV/aQwqNm22ks2hAgEjHWO
         65F1Y/ZV5N5mH4BUs4w48S+QgZHPhUF+zsDHUPH6bkDE2wU43CTrYcOD7gpO7Brrzc5y
         O4fD36MxDX4fjmorX616UU02fjoz9DX6hi0rt0O/81WiB6k50iu/kk8BDQ2sbgO2bE6L
         aLr35b9I2VJq5lCZvli0hKGIkswQzIMxAcM/cw6HBTS7w06xnkfzku1nl7iDQnJKAC+Q
         GjkINxuztxqsq7etAKwnldOAUwWZWOHXen0TZ+iLjAIAdeErEv1JRaFbfGsTogpIfU9w
         wNWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        fh=DBiRDRyn1LgBuiPCLH1VxBbDPoQNUNIpOLo9w1TlYX4=;
        b=XpzFJv3auk3uo1dvSlx48G1+4cqHZnZtGd3xBufEdMav/w33CgCvh2JBMlrPFBV7Bq
         rmi3o749OOcg59HXg2lLY4b5unruiVLFxDYFVPqJHDidH7lvbXncSpO640JHpqYPI7jQ
         oND+iXKhm3bED/rfMMiLCzh89Xzd2wU5579m264juctJY9ryTPYp+2VIFgbbnn592Zot
         11Ozp8y4nHBQf8kdSOWUT0S9kREpEbn0Go3eFdbIkcB4Zzs5yTvLtMSRWqGh/b9GzL6d
         3W/2+J1jqIOiFeDUuEZWIqmuGRRHfIftaehspacwA0mSdbFirgru3nzTUuD1F412uuc2
         jkcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987853; x=1796592653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=RJf/lVVIaZt1ITw+HOG6xP/4jE7uADa3lXjsIgVCVwpsZI0E38uEeou4Yp2i2cg8BW
         vhd7+1we861aLz+lFM34CCyMW2o7quFGlYJ0aenGl6YVm1va6rLYiqVuk+Mp3nJhAKpV
         MDOdt+f1sDr+duSaAeB+ZRqPqSFfTvIY7P1DOpvdgSK0huJyjO1x+yp4fqnol6XUISAG
         wMobSSfiBmyNh/DpGk6E9xzgl04rg9z/lrZMoc388v+NpQubG2yJiJaiTtnuA2Wf2iLN
         SMbN10MmvM89u4ws6MbkX9yC0R81m8y0pFnM2CbpUC6n3+q6t0x4elZgNxwYbIddlK5s
         q+QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987853; x=1796592653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=RCueMNLvtj6TgusbH7SjwnQY/+ifxW+E8bAb3LMOPommVHylU5NHjwbxwbjCb2751L
         8YwSthTEd4fAof7zEa2HhLsacAv4RlTegZbPy9Cy/0yPQUbb4owl11rLKVd/kKVl8DzE
         sNKzBIgItCjsZcCH5r3OgOkXS5OhUIKppI8LRuJmHIshtFl05WEMVLAV0z43XYzONAqB
         PlrNb3jjq5eBiD9mWwtNIVUdr83F8rwVNELy0qkSvtGyDfyqxiYLs+nLHQbBlSHvIOOf
         rG09VQXVEzo5hGOIo7Z3d728P/DI7WJku+Ue0+0ZbuDQlrSofrFA5AZdx0v5UlYmn4qp
         TZ8w==
X-Forwarded-Encrypted: i=1; AL+hErFWlVyQB93O9/OrDg/K3grT10Sqge9xPvC202wCCUmx4ovJCE+tV07UnHtZ2mZ+4uAa7UYpu59jeL8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QR9sV/F8yCHxR3iVKufOrgv+PPp6gCPqhqngTh3Def3sYwvLL
	/a0UbwhlqmHYHFMJWrnVX3iKBybuU+AnLjNnaRrv3jqtLrV1Z5xgSa0yvYqCVEkdq76z9UN/yYe
	RELKsbTpVjRC0VThm0GeoQE240DbvF/4=
X-Gm-Gg: AZFdTZf25fySUwn9FDMBwM8dWTQb/Exr7k4XxIA30DKVHE3lli4WC7lI/m8cVXTZtxa
	9fLL+oGF70Mi6VSCOPiaCqEublS5jvUwq0PWZPZ6rBFOZ2GxIrGbrPxLRW5afo0PtJvgGBYjlpv
	NAuXo0JCQZNLuYM0083iysQ/GsxhFXT3HLVtdvE9Tmf24kQsgQN247nVe+ET2nSX1cOp5ll7RYO
	Eg7q126J33NaWhRNCVZemPc5Flkf4ALTHOd/wM8ckCL0yDDAsVoYXcjUChosksP6uTLptem1tKO
	YCDtrjsQHqKTfeL0Ml7qmS9UMXOPpycoh55LlSx+O9cGwbzdaVhf6ds+u7f7eW34UQLfsVItAg1
	38GCA/vslYQr+f0C8TbklVI6BF6pEJBcdI9m/SSu2mTNT33Nk5xkVyXHAaeAwN9JTIt2CTg==
X-Received: by 2002:a05:6402:1ec9:b0:6bb:d5a2:721 with SMTP id
 4fb4d7f45d1cf-6bbd5a20917mr1828612a12.5.1795987852496; Sun, 29 Nov 2026
 13:30:52 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
 <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com> <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
In-Reply-To: <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 22:30:41 +0100
X-Gm-Features: Aa3M54rtRnrAm8FjaX0AtohOiw4mb6SyNC4NvlgBEcoj1E23NDOyvlu-womVzfc
Message-ID: <CAOQ4uxhZSebgF1NBBtPg4UXZeUNOeaN3ORzxyyzbx=BnX-sryA@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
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

On Sun, Nov 29, 2026 at 7:20=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sun Nov 29, 2026 at 11:11 AM CET, Amir Goldstein wrote:
> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >
> > "vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"
> >
> > This is not the best description of this change.
> >
> > A better description would be
> >
> > "vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"
> >
> > Which is exactly the behavior change that I asked you to spell out.
> > You spelled it out in the cover letter, but not here.
>
> Hmm ok yeah now I understand what you mean.
> I should make the commit more about "let userspace know we have these
> too" instead of just a "add missing flags".
>
> > The commit message should also mention FS_IOC_FSGETXATTR
> > but for brevity the subject above is enough.
>
> what about this?
>
> "vfs: fileattr: advertise COMPR/ENCRYPT xflags on get"
>
> and the masks patch could become:
>
> "vfs: fileattr: add xflags masks to internal and user API"
>

I see no reason to go there

"fs: advertise COMPR/ENCRYPT xflags in file_getattr()"

is better because it names the actual syscall name.

fs: is more standard practice than vfs: in this code base.

fs: add xflags masks to fileattr API

is just fine as a subject IMO.

> > The commit message should also mention FS_IOC_FSGETXATTR
> (And I'll add this to the description)
>
> >> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> >> _masks API upgrade for fs/ntfs ([1] and newer versions).
> >>
> >> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> >> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> >> for some filesystems and read-only for others, to avoid breaking
> >> existing filesystems.
> >
> > This sentence is very hard to understand, because it is missing some
> > important information.
> > The CASEFOLD flag (and now COMPR) is only read-write via the legacy
> > SETFLAGS ioctl and read-only via the xflag apis.
> > Also in your documentation patch, you list them as RO/RW which does not
> > fully convey this meaning.
> > Don't forget why you started this patch set - BTIME is also going to be=
 RO
> > on some fs and RW on others, but in a very different category than thos=
e two.
> >
> >>
> >> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> >> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> >> all filesystems.
> >
> > ... in all the uapi flavors.
>
> Hmm, yes, but I should mention both "uapi flavors" and "filesystems",
> since casefold can be toggled only with SETFLAGS, but not on all
> filesystems, while saying that ENCRYPT is read-only for all uapi
> flavours doesn't mean that no filesystems supports setting it (well, in
> this case that's true, but in general there could be a filesystem that
> decides to expose a FS-specific ioctl to enable/disable
> FS_XFLAG_ENCRYPT and that reports FS_XFLAG_ENCRYPT in fileattr_get).
>
> Anyway, I'll change the message to be more easily readable and mention
> these cases.
>

Just try to keep it minimal but also accurate.

The fact that ENCRYPT is settable via another API is very much
non interesting for this context, so just need to find a phrasing that
is not incorrect but also conveys the rules about when it is ok to
put a flag in the common mask.

Thanks,
Amir.
