Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577088;
	b=n9/Pveqe0XY6+gxvUQ/WVWOkmzKVURGI3AwyYyAI3kDieaYV4rhxDxponF7Ljn1H4kID
	 YPDXpe2h1n83LmboZFCKVV+wcsWkAx3BosD2w0CpCc2fmvCRtzWmM8nPdmnXPwwO+jSbE
	 v3crg5sdzRFE5+yN2UVMWKY4pp1spIXCwqvYZUFxHczK0jeHW9tswxqQMwDjle/bp2Yae
	 SKAnJHQ74obw5drIFEntR1oG3VuwyUHhXgv3eWbBACMLHWGUnKk8IG2LAEjvwBdUMkojh
	 pAcjegtz9QJ73dZdufmyPEmmoDNnsP341SGV9iwXkwvEQn0dieBIXJhxej6dIXxQHNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
	b=xj1ybZsCOTVLzfBGJd5tT+YqLl0yBFHchJ9rSb99WvoUOpDUS6e/wXpY008yvexyxNvu
	 Y3oc8Wv+czNOxfAwcQrWsOZJFNovGJ/fto+C2R/hTI+glnjtcPwvo+R0utqsMddSfmNDE
	 pLI5OhM1HLNICFDM8gb83x+6psySql8Ns49zTe8rrj86Z7a5/OseKO00sIb9nCM3AV5F/
	 Urd3+Zj7d488y7iGqDstfo8XRXj6ePrBxib504bjrqRsweuBGsd0FmWbSRtumf2EzfzfX
	 ehbLCZOZJVFnhpmOnOy7Ox9f7mRYpv2+W6onvYHABJdYHexexrtOD8YlmCe9j/JG2DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2CC606A330
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 17:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC2CC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5786591a12.0
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 09:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577086; cv=none;
        d=google.com; s=arc-20260327;
        b=qCOKknAM+J2U+7o1NP+LETj9K+20o2LwaEMpl0UeXIxZt2JcJoigIfyVMijthPti6j
         tbs/zn2okrRmeu1/omOzN3DAIZu+INcldqBiWYRpWxBqhXUvF2vVaLPnRw64tifiiEWK
         9kq8OLBpW1BvTfGQh7IimcKl2X+2HiVslsQEVHd4kl1s/mDkNNVVYXZHUvGSFbPk5CjE
         70RxpznZrTmVakmGHELGeY8GJuvoPBTh6krvwHhzwqbZWXFLKCt4GX166FJdSChtNXHf
         Afkcsi8uItpg8AJf99SbGBF2/wkIfhilWviP2/XPQrNvhhcod1M0wcmYcTWVst48Mtcz
         3qMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        fh=iCnLobKAo9K0jbDKaug0wFNQ+w0YIBkXTdnxeNVPajw=;
        b=NWazllyCn2W/sgaGBp8INqGFndclicF+6/frmAitaSUnRKRDbGKHu+I39yLq1s3L44
         IrlxENjPYLMrpUMh/B5fEjjXMQmBMQTulaYooP+5iTpf4z35AGzQGUTwYsx+03U20szf
         SW+n9KRsECruU0sDqTqUsPLw/pwYOEPwAfNexOvZwmtbpbDVoj1mPCXEkiDD0xgxV/IT
         GKOScfbZtD0xAp0ByADMpe46VTL8/Vgy8W+t+4PtIKPiGBgek0VVU1tcLX0aTkxe0dn1
         9rZxi5wiI/xfaTcPbB5rVUtUbmviJ3aouRSiwPhOSAGfsPsnyML5vE1zSxa8pU+wFjIj
         T2tA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577086; x=1797181886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=dd0jjCwJc0dBSr5O9/RqadGfN4qmOf9ImCnV9DMSbjGek6SiuSIMF3xGF4a2XqPRfa
         l1wWQCig5lPD+pMQqOmvDm68huzIhsBzPezlhvRpSLyW/eQFxt4ObtoPkDEYq0ny1NVE
         Dc7Dw+pbeiQiCM8V3wGLnUvc9KF99k4k9QfG7W2xSjUkUar9+4VeJvfIaV9UvOeL9FLP
         gqpGrq5AtMe+uHNIX3yhcw1wVq49EjDiSh+1HHgqI9m3pToXZQhHMZMNuszbCIIqtxTz
         J9E9wu8ZELNLWIkTFyJ2XwTYFc2vH9s21mvPE2O/1zBWXs/WbnBAMg/tph0RqHRB1YhC
         W6Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577086; x=1797181886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=NVKhndumkORJDneKrCUJIC3Ol+w7bDLXyFZdp4WNoPgo0uXY+Z0J0FETBmb07L5ojH
         HVf221PVOpQibGKUjc1J0Vy3d1zQXMKKMzRSh60sTJUgnvey0rcQo8hALFScwrP+EIJ8
         2gtFE/tKAURG3AFF/MvHS9zovG5ejancXXxyWNFO5IVAh8LZ1ncUzGtxTl4P+6LSDxpy
         gJ/dShuty1cBzZ9ouLq76bQXxn1o3PijnA6YdBzdvN16jA7OWQDn8BUwAfRcaupAZT7R
         mzpntMmcmllg0a0Dbe9nd1xj8hhJkCUgcFdzi+nNIxsfIwkicuR/f7vsJE5o3vYw/rw7
         6rRw==
X-Forwarded-Encrypted: i=1; AL+hErE1PjbmvZXQP7nDGyyBmXx/YvbN1Ln3kH7FNES+6cgtK6D5VH62qovmDT9VGxCOJ8cEIJP5ALW1J7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdFQFOb9a121vzcth140YZtWCFBdT75B2Cl5pJjS7x4E6O9h9M
	sL18tZ+Fx85vNO3Bqyd1V4ByMbHAJHmmTgOxdff0Aug3ANj1yAir8Tx2uhg+NgBeqAAvoeEvhNx
	8XW5oXNDCFqYFWgNrHylvacvnQHc08N8=
X-Gm-Gg: AZFdTZcscSyr20nt6N14Epk6sVuXGKaB7d+SFEtJmJFwUlXUXbE3wHbGOKfGlt1gZ2G
	wqhdLSiGLSFOvIaYNdLmNJgwoyVWQb4sL1Ph1g9Y2G0hdNu1xO4GSBS7qNxb2cdg6Rl98o4nfnz
	rlDcJCFMePGpsv+NBgzU0XMKrCsCr9iY1Sj+7QOTLW+/hXK2tFloWwCtcxCMcpEU2raJsNQJTEN
	qc6uW8EBb8PoZtvXjB5Cv0wQCJHYK0joZoe2JINGgiWF+elKNDvGPdIfHLW8rFS/8kRnsecFApE
	SxpbQLQ6phNSmslc7/yZdNiEVA+b9TVRX1hSm7KDjY3uod+gxKA9z3rzGcK5Gu5eWj4FRyYZxKa
	3z8BysL01j30x8GjVMy8qjmc6bQy6UL9EetMX5mzRL5yFh07GnPgg0d3VuvWO4ZgCpxp4wps=
X-Received: by 2002:a05:6402:c706:10b0:6b4:8b1e:2866 with SMTP id
 4fb4d7f45d1cf-6bc9c6bc994mr4237274a12.16.1796577086006; Sun, 06 Dec 2026
 09:11:26 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
 <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 18:11:14 +0100
X-Gm-Features: Aa3M54pltGY74ln3v9ltAyP7zN7kvqiFKu_b6MVcyL4Qkfz5NLe0dDuJclxmzzI
Message-ID: <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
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

On Sat, Dec 5, 2026 at 10:42=E2=80=AFPM Amir Goldstein <amir73il@gmail.com>=
 wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Add transitional get_only_masks selector in file_kattr for filesystems
> > that want to advertise their read-only mask on GET but don't want to
> > receive masked requests on SET.
> >
> > Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> > underlying filesystem returns masks on GET, otherwise ovl_set_protattr(=
)
> > treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, is this commit message correct?
> > This is what I understood, but I'm not 100% sure.
> >
> > I wanted to mention the actual bugs fixed, but since I haven't
> > understood them that much I didn't want to just leave the robot's
> > explanation in the commit message :D
> >
>
> It's ok that you framed it as an API patch which ovl uses, but in fact
> there are no other users in-tree at the moment, only a future one,
> so we can frame this the other way around, as a property added to
> solve an ovl problem:
>
> ovl: do not accept masked fileattr set requests
>
> ovl_fileattr_get() reports the real inode's masks as its own.
> When the upper filesystem supports masks, the VFS would send
> overlayfs masked set requests, where fa->flags only contains the
> flags selected by fsx_xflags_rw_mask.
>
> ovl_set_protattr() treats fa->flags as the full set of flags,
> so for example chattr +d on an append-only file would clear the
> append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
> not catch this because the request does not select APPEND.
>
> Add a transitional get_only_masks selector, and set it in
> ovl_fileattr_get(), so the VFS converts masked set requests to
> unmasked set requests before calling ovl_fileattr_set().
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>

On second thought, after seeing your answers about failing overlayfs
tests, I think that overlayfs should not report masks at all, instead of
reporting the masks of the real inode with get_only_masks.

The masks of the real inode do not describe what overlayfs can do:
overlayfs implements IMMUTABLE/APPEND itself in overlay.protattr,
does not allow changing CASEFOLD, and before copy up the masks are those
of the lower inode. This would also take care of "bug 3".

So in ovl_fileattr_get() something like:

/* overlayfs does not support fileattr masks */
fa->has_masks =3D false;
fa->fsx_xflags_rw_mask =3D 0;
fa->fsx_xflags_ro_mask =3D 0;

This should be done in the patch that introduces the vfs interface.

Then, this get_only_masks patch keeps your original v5 commit message,
without the overlayfs part. It should document the future user f2fs with a
link to explain why it was added without an existing user.

Thanks,
Amir.
