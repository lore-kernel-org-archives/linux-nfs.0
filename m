Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503319;
	b=vz9mX9NsMEGe+YCGCqVNjLUksQa6JXjts2NXetpUskHfvbOUdBHbs6RcJe03Kvonkd5i
	 HWlMjZutNAZGx51RhxGLajN2QXMIBtbT3bg9K3FxkCdk9bvsZ/5cupk9KMz+v4g7zZLbc
	 ykOMZe0a1vGT/z2iifr0lMV4JVEr+O4StPKmUl0gac0h7tFZt+jTgESsjcXRfnn2V5WIK
	 gEPqrd+46lhoNaSHHDUc+UxCd9UuCRodmFa1+8udUdW7dGz404ujMXBg/Vj3Ky8wNiNzH
	 yf1IKqt6cg5r4HPEpLg1IwRmrJ90hY22m41lxheZ/G7NydJkeR+LYkTE7xWdlFFTizg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
	b=y5814rgh6jgwQjneXve7sym+xXoT/Ja/SSyRBozRTziqP2ECu3kXN440fpygYmgxmvPl
	 CMlbCQzad7+GgXbY8rc7U5gQjW3Oc4Ch9lmn17MiUqgWT+6bp3nLvcr/RtMdC8UTT9hED
	 f7EkBWTfwNjAd8isS7LwdFry6aPRPGuFM3Zm5TUFEFjfzPqXckjAKv4PLbLE+WBJc9poD
	 gZ0qjsJGLuyOXcjO0l2ZYicObqlFDV1WiOHNzaaFT2wx74bphYaNRzC9be73nyWYhqwM9
	 SHUBc/JylEBCjigPbW9ReptlBhVwNho2is9y3mhU5jl4PY9T7OEeCsUvvkleeQcNSag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB678606A330
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 20:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB678606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2491366a12.3
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 12:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796503317; cv=none;
        d=google.com; s=arc-20260327;
        b=TkcnaWSIHnRmgDE9aq6x6dYo+gS6lsyc8GEDXw0WWWv1Pp2QgI/5gQHgbLS/9bSm0C
         YeE+ViqNYuDXesM7b3Q7tWzxUEgGxhAOP+5swY5o3y+DMowzA2wbhMSN1g8Qeg6dl7Rj
         KsFUocd63qLvRJrOzGCh7geFtTdF1wgM91ugNXEkqE4/BN7I5B1qSxkYpnEUgS72UcGj
         gZ2OoQMMD2yllfGQi3n4Swv0FcG4pygnIku6sGMSPpNhXcVy6kBhtwT3vAkD5M0sEn3m
         uRW/SqtsNNp41YMgJYpAMcM9GI+crM59JiHU4oA8uYm1aXQi1875fJ11mvvI/Yt7CnRj
         G28A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        fh=d/8lR3a4VaATLaV4vf5NaPVl2rVTKIzsmyNAP9OTj1M=;
        b=LWFlf3+T0v/FDsFUQIGXi93gqscsZmFW5do6iZIlB+AIeGZFFT/P+KqL72wBsS2yuf
         7JJUADvMWfsMt6SeDdXl1SkdjuUa8Tf62C5ryZSPJbLkeqPEGUbXRpf5+CH3psw8I389
         abb8Ly1PqxIr4+Y4o0GtZcd/wMODIUHRM5EjmVh3fghgDTt9zbAtgQkEyYKXnDgmaIOQ
         dLleDeFwmazqfJaNaLIjDxUijUlI9995HB4bcRHivoHjD4quHBDpR7JzpqQQdSzYhF7+
         EbVQfYfnVPUFQ2O11O0ayXvXpQIskmV8RRcp8mTll1fZGWWtXaBfOKt//D/Xvo8zn442
         vnPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503317; x=1797108117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=rX396U7IYN5V2yRUNj9egh/Ln28U3+oqet4pos/qMAd+nSDk3U8zIZYh1InihbkAl/
         ET7DNm9AJS8CM6FS1d+kn0AlT8TyyJnSyvBC0fk1teQWt+/R8mbaTA4G+N29AEQHtvve
         uYXj4UwWuTD2S9/ideZsKw/Pn4H6HNLnIe4LgokziKCqRKknINst1t9Inj9yNiZiMXog
         hRkrk652LGeFwxL7EVVQmmOIr2glM/sGeyud4QbSO4zk4oi3LVcNxydxlqwGXisTUzvt
         mUIVf8oWdGwVw0DeAJ7rSpZhER2kCiuTWI7etXHiseARi/2acC/Drt5jSS4EkCC1+M+6
         XUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503317; x=1797108117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=y68EJ1HHwzTV9ILkLJ7fs9cXEc/a+gncRgRgRr0r6yrR1/ALLBa24V8Ss/LX/MTFrk
         2VHCLQTYYNJPyJnaCfa5DPENAehuqbHG7KPKD6JD1AovhjJtSbkLviRYOsrJfrGU+LZ2
         Xa2NIVcd/cu8uG4sfrHVsp8PnE4QMWZxek3sSjTs14aRZdAQjJPxylg+4MGUjmrTkubz
         owweGNMziC2JYslvcPsJ47JBUwgwgNMY90Cm7NUnk402EDnpuw9sVvzcuLgMnOQNoB8M
         lxT/5URPVfBDD3rjqSqps+XaBc/lKflU+360FRvZ/70fMe2ijjB4mPf4lUCkNVPevNj8
         un3g==
X-Forwarded-Encrypted: i=1; AL+hErEL7swO/CQK4XOUa6STGisLFV0GzlBQdEBsi8Z3AA/pvpOlAa/3hpW3prBM4R0FZ1FVDnq+D+aJNEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE/h2gDNQC8TOiCijYBYzj2WhRhCZbBqJibGK9apRXzCvRM1ou
	s8rYSY5pnOEPf69Qih0VR/joC9Kw8C2xhexK9iQkd8HYRo1WzdlG1aZGUoIGInu4e+wvGdGtcw3
	udF/4ys1KYTyl26qQHZiSQfUgEbYGyCg=
X-Gm-Gg: AZFdTZebx/++IbCacUy/fddATEs9JgAVLTfWSr125ROaHc3jExBJYwYod12FxllWzm5
	nuSbGilGtnTqy/h2DAke+S7xGnfRSK7rEJEm89ja4la//tg8Fz9MI3rqectlXurI/kmlopKJn7o
	xkGIkGvuQEQwyQJAGT6wFlNa4eH0yXt8zG44RhYhhB9SYt2qcMyahqUf2g/HYqY1VFdbP572m9m
	Piao4v0CEBhXBotWbZt0V473vUTeGjmXIX9ECXNREIcLH1PmdCTCBKZVv15UNELuDnQ2DGfnVE5
	PiAsrfdncJ2ZkV2FksVTKuLW+ptA013WUr4geOwjfVW9ggx7GDN359ry9o8y2yu2VnoPcw/WQ8l
	oamqcHrxtoR7M/dbP2zxTIp842GlSUi2satINRB6FYuCjbx0FvJz8FMnI3bsQZ0dX6iJeoQ==
X-Received: by 2002:a05:6402:3716:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bcc0bf5b9cmr2918548a12.5.1796503317007; Sat, 05 Dec 2026
 12:41:57 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-10-koray.fra@gmail.com>
 <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:41:43 +0100
X-Gm-Features: Aa3M54oC0bp3nW6ovV_11FtQqC45XkPhVG6lASjgDgRWv8WqUnRdcWwObSa04q8
Message-ID: <CAOQ4uxh6acj7fs+Hjb_WqgUokLigjc8cveyE=NtFWgweBuB-wQ@mail.gmail.com>
Subject: Re: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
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

On Sat, Dec 5, 2026 at 9:21=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> > fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> > advertise them too, in preparation for upgrading ntfs to the masks
> > API ([1] and newer versions).
> >
> > Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> > filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> > following the FS_XFLAG_CASEFOLD example.
> >
> > Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> > FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> > FSX_COMMON, following the FS_XFLAG_VERITY example.
> >
> > Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
> > VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
> > ntfs sees this as a change on already compressed or encrypted files and
> > rejects the operation. Fix this by checking for fa->flags_valid.
> >
> > Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.c=
om/ [1]
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, I kept your RVB since I just copy pasted your change, but tell me
> > if I should've dropped it.
>
> It's fine

Only the fs,ntfs: change it to fs: please

Thanks,
Amir.
