Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566353;
	b=Rx2HHdbH1Gy6t/hrX8+v41+3EUPe6k8wc5qapvBEDw7F/xeb/Xrc6LTCswqxmL0YfgSx
	 rjCKKvNoQSUCtaMPZ+jJFm6uBnnoQ3lJKX3YlW16kF23NHAngim9a7ksgIkk7KFqMOQ/b
	 PXy2hGmJVJhuNW4qMqj8EvOwFZ+kcS7cSBoAoo09Q6tOKIDF+pT+/QQmlSrf88JsSTw1e
	 5m1fyVVBXBSSaDEQU4E4NPjFaajUFhzoBKT+DiQAQqOBCUAwS7HzJwitVY7TAMTuKIVO3
	 bRCyFquuaIbH4EMaQ4/Y2WaeT/ZPoQUcNK2ROmw1XYRKs3mDIt2CGa8MiIib3JjD9Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
	b=pmaS0Ihj+41D/SNmJIJNh9tuMKblI+ZRmwib4qtSaN6jIBHgZ7JYkIxr+1MOZe9axHqg
	 UtuQzJ/Eaeo6lG/G5zAlfaM/ZeoEdzz/E6iALtoeOtv2+iqanIlFuSkFAID7jIAVQaQBo
	 BK2L2OrV+e7YJ39/ElQa0fNhYBbaUChERdlm/hORFox7Ot5mXfLdh2t+3RoGS2hHk5AGI
	 krm/fMJlWEDm3NZxWI0izpsMpCbViuYDGtu7FkVjKTkvkp+ntV7zJ/G4+qvwbOjTUkWp5
	 p3yeeFcygtdNgl2GRTZzWM+5TbSraNfPp4/YkE3WMEEdpLxc7hy98R94OjEF5NRG/Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29583606A322
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 14:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29583606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so3212414a12.1
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 06:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566352; cv=none;
        d=google.com; s=arc-20260327;
        b=Ldfd7e7KxF9R4tQaKbpU36rwISIfaMls3VRZ0KNPOZAcs3PZ8RQkoj2hlYuecnaQbC
         33luMptbKigcImOgacvIFHwqe+2z/VUCNEeakYs0QRgA9JQcaMIWOpyas+7qPxXs6Ztr
         RsfhfLQ0I7tbVvVBDsU3AnelITGF816QeL97LHWCIus26LlVdfzQwnvNtAplbaboD3tg
         6ywCwdAaZlTOGKh+pnTmBW2imxdr5AYugt9145IFxwpwfHREaLf2iP/xLV512aKFWDw1
         s5MI5i+qipufrJx1p2OdaTMaJSu/gChb3UU71LEFXQyFeByApDKe5GrTwRGsC9BKEJsf
         FRAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        fh=b9jNA5SZPtylwoh4D0dFqEWsFI2VpzP1dE1L8zBdZos=;
        b=LdKAkfwenw7TMcdSDDmtPArMOesUinfu6ZpVUBKMzUUZnbbj8ZBtpujKg/QAx5cW7n
         cgkQbSDxOesbr4TBq/em0GMj2TorL9yJiQnL83S51q9IhyfW6e7LYqicYCNXtiMjpKF3
         Q+jbwHW9/g4CWjamGZnG9XyMo1Pl5aX9XsklJYFijYwhx35/qCpiPtdsYqRF3SfqkTQ4
         eVv10u8Ea/jsDX+k8YM9jhw0H+sFW/9FMoZE7PoHUtjfbYj0Aip1LXb3xKF66NRGVe6u
         d+qHXkzq7RDBN/pj2HYQb/4dakU1yjWUC71wmCQhr6moRZKqxaKeow7u6fazu8j+m+6j
         yXtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566352; x=1797171152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=hSpMwpIMYnbEDLSY0293CBhOICvHQ9rTpEGa0shtH5l1IyI4ZGb2ZxXULOYz+jXgMo
         EH18pAWVbdIimZjKaJJ7+S2nPItgtXn/Cie9wj8fcqwomRUWNie1nqAAbN6YjkQkf7b+
         Ykg4sP4GZkAU2FsoKLnjNJv9J15no7vt0gY5dM9v+u6nhPYs4jET+M9hqF8DchyYrdjR
         bWC2mWLRlUJUzuR29ei/DrOclXX3wJwkGfWrcCL6tkd5FSr33HXe8G4kRPeCMeFeloex
         ZWCVjYDsnUFskgI6aUuBlJoLri+9XGT9TagZdVs+N7fyJUmgSmqQZXk6P5IvDGIVJyHg
         fY6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566352; x=1797171152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=2jsHcCLxvrB4x2Ga4Sn7UnL4BFphzWZW6AgD2CgdFPVnQtqDaVwOxYeXr01uNDkTaY
         u9rufSUMoSjKzHxTQJI3doHTkGMUxj8B1AGHaZxftz2PjPMWH1wiezh4/wLgpXQGL/Bo
         TVDkJS5+ap00QqjSVJSBD+v9xqsvIsbsQ/K5r6hyPNuwGmbOAyc/0f1ImRy0YpeSEzAg
         rPCfW0NkJ3vRpO7o6vRZCnRebpjtquPf+sD5nTVguP2Py2Lda8W1ReoJlXiBa/i+Eawg
         m49V1icQ6oVi9nQV37hP+YE/QQecqrokJMxb4BDk7lvj7dynXl2V2kMxIDUMmQMGDfMx
         0ygw==
X-Forwarded-Encrypted: i=1; AL+hErFcBYHaKmzPQNPerGmdpJDe1wLR8F9kaNrPtM4Rw9b6lhjxnvpR4gQtcOONPIQJQXoryfT6kGFw2Kg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGETGrT2tnxwFuZnKdamfJs03XCzWTsUTKxdKS9jzv3mCbCjbqk
	4JtK8f33Xhcq6q21C24DLXL2nWXfoCelRrw8hFiUBW+x8c8ZkPnYAtfjGaio/OLE7OOZakAvO/5
	XHAjfley8GN0cHHOxGTWNo7rfxRt1a3E=
X-Gm-Gg: AZFdTZeO9vpc9uPT5XY9Z7wWDXEXbmoEqCnJxqNToRZzmSdp91i/slQC/YYuYvj0egy
	xy9Tq7HoIpMXLGlnbLPYAktauJU1PfxRDvh4uA+W+MKvk4dljc/xdQuyyrMXHvRRcC4y57wcxhf
	zlYYbsd6UzDH1BT923lF2zrnJn2Aiw+uSap6xoVWs+WwWZoGBjtG9FE5DxzvMFbqbilrRcv5N9C
	4x4+I1ZBQXynbM5QhfOy3kmZcn4W+S+OiVU39+4xjplRO5mPvHX/zzhyIkNT9FKtHUxc1yAPEMx
	b+Le6PueDa0ga8Z9kCpM0EFdFizKhKaeiqmRD8vFPQPBgWcpBIiSdk97kxv0CcmKvvvtwKsbS2Z
	glXpXvQqz2f894yRcbu/yFS0kR3X6yjCToJHVM2OHEH+y55q3JTgdLn2DepGvAh2fVBwAfw==
X-Received: by 2002:a05:6402:5106:b0:6bc:a422:fab7 with SMTP id
 4fb4d7f45d1cf-6bcc2261149mr4206561a12.44.1796566351450; Sun, 06 Dec 2026
 06:12:31 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com> <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
In-Reply-To: <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:12:20 +0100
X-Gm-Features: Aa3M54qyRNUZABNDLrpk3jsv0g9mmplawpbwNmXD_vNlQeJtobBn31tpqmrL0ZM
Message-ID: <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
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

On Sun, Dec 6, 2026 at 3:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 2:22 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >
> > fs: add initial implementation of xflags masks to fileattr API
> >
> > "initial implementation" is too vague, this patch implements
> > the vfs parts of the fileattr mask api so just say so
> >
> >> Add read-write and read-only masks to the fileattr API to let
> >
> > to the vfs fileattr API, to avoid ambiguity
> >
> >> filesystems advertise their support for specific xflags, like
> >> statx.stx_attributes_mask, and to let userspace specify only which
> >> xflags it wants to change without needing a RMW cycle.
> >>
> >> The masks have the following semantics:
> >> - read-write mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace:   specify which xflags it wants to modify
> >> - read-only mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace:   ignored
> >>
> >> And they should be filled according to the following:
> >> - GET:
> >>   each filesystem that wants to implement this new API fills the masks
> >>   according to its supported read-write and read-only xflags,
> >>   then:
> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk v=
alue;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
> >>     xflag value in the struct field;
> >> - SET:
> >>   userspace fills the rw_mask with the bits of the xflags it wants to
> >>   change, then:
> >>   * for boolean xflags: it provides the xflag value as a bit in fsx_xf=
lags;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the=
n
> >>     provides the value in the struct field; if the xflag bit is set to=
 0
> >>     instead and the value is 0, this informs the kernel to unset/clear
> >>     that value (if the value field is non-zero it should get rejected
> >>     with -EINVAL).
> >>
> >> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_mask=
s
> >> selectors to struct file_kattr, so we can know when a user of this API
> >> (userspace or filesystem) supports them.
> >>
> >> To eventually make both non-masks and masks programs interact correctl=
y
> >> with both non-masks and masks filesystems, add:
> >> - fileattr_set_{from,to}_masks(): convert between non-masks
> >>   read-modify-write API and masks API;
> >> - fileattr_set_convert(): handles calling the above helpers as needed,
> >>   then calls fileattr_set_preserve() if neither userspace nor filesyst=
em
> >>   has masks.
> >>
> >> Note that this is only the initial internal VFS implementation: it
> >
> > Drop "initial"
> >
> >> doesn't include any changes to UAPI yet, nor does it include
> >> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> >> project ID using masks.
> >
> > odd remark - user cannot set anything with masks yet.
>
> Should I remove this paragraph altogether or change it to something like
> "Since we have no FS_XFLAG_PROJID yet, return changing it as
> unsupported"? (or something else?)
>

I think removing it is fine. I don't see what value it adds.

Thanks,
Amir.
