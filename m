Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529709;
	b=in/NfOrMCwiqknFPRCCCzwIQKeX8vkfQVONHWvRR/jvgleRUNap2hjNvU5Ru6Wkc81ea
	 uFya2XyF8aM6ESA4fQvtSRJl3KxxYYp/ZQ9vlwueZegTdBlsEv5qb0/IQCk0ijlbaXdOB
	 8GNsjCt+j6Q8dJe5VwlenUGmUStBbGiePsajqFqeLIYI9/ohZJIZ7cNQlMpFjWVqqAC2M
	 lEV9xFesKA5RNgpJzuH2tLVJdVBG7yE86+mVm+9V8xSXiWv2tNVPLjcCLZapj0r6x3KyW
	 LhdSmcbdUQkXo+kGHxERgXwcGxR+GSwemWhrYEyKocm99VVw9YDZQ1LvVAATXVQjBsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IS8Ewvh/dMpLbSWCO51t5KYqgAUw7ZJNaWL2NH02O8U=;
	b=eHO2S2WViTNaVMiU4PcslyrjfRWawId+7qgCM3441N2MtUb4SniJ89PGDOLaCfJhIN/P
	 lgQiiA13u1CLpVZF5kvqww2TXEFH7lDGkfADqHIAVEEAegVgzHzwRnh0EZvdO3h5CPUHS
	 Ypi4RuI5inOrFGcKjYH4AA57OlWwLXYxCuyKckEREpj+adxJ3z34CDNTQHs5dO55wkKxv
	 H3tyLwkosbE3bYqzxPTd9VuBuzT2PJYcj8kKvtyzAbA0PKu2SrlL3tLISLli19o5QlqMq
	 CD0jAH9iKcwIE1zJklFx5WnJZMLzrGqi9CzkjqQo65+Uq6q3uC+ihxQqyRTYHw3H0hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xphZ5kDd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F402606A329
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 17:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F402606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xphZ5kDd
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c521de65d01so184559866b.1
        for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 09:48:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529707; cv=none;
        d=google.com; s=arc-20260327;
        b=HXLD9Cbs1Eyg3eJ0G/0PZ4g28vA5qzK+s6mwxuTyPokr8/5It8wuhT7ODxlYQx4DNf
         Yt0pRUtXSVfP3V6aT5eBVZqZjc6CCI3G0Qnr6fJq6QR2ZYcKHXrJZVW6GuZemWuIu+Df
         tUUYcGyfO9eM6rypx6PeZD6jFGzOxwxhwFkmlDetvzOEXyFDcjcu7vMAgDNgzqoaWTig
         OQ6pUqugTWLsSfE+KhZ5/F43+Sg4XRNO9BavOmrZklKsf8vDU5ok52xtEYw/E9ZXfJSc
         tWkX7ifPNL/+jT5gj04qq1RMmzQp+YA5xFfjz278R2U5VG3GNkpK4gkF/VvAlgViF9Dq
         cz+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IS8Ewvh/dMpLbSWCO51t5KYqgAUw7ZJNaWL2NH02O8U=;
        fh=cYvQTllx2smnLb7cjEjVtX+db1YcN2E+EQqILmRzXu0=;
        b=RTefbhBrKJK9OT0Z5eIF0RbjPz09D4kV1atsSI/Re/q0eYe4APu9W5EsvrCvm76JVr
         KjsW1RYZMI3YbscdOLXJQKncRvyx4ZC9RD5rljT2Akg3yCwqWdX+ljXtGVQdOSXnZjnQ
         nejCrHWFGREm5X1cNQbj4jJuBVK+FSlwDEUf/JYlgvpSpnwn1cPFwy1vQ+zr6CQ+6hU9
         QDTz6P0Hw+cm4VoEa4L3jcBUhTpGwJGDjQ2/LMUkP12DKPnrj+31VK+guheheELLLdRr
         ey8rX68eYx1K47l3KrFc4r0wbZGXZdKVhfKANhBOq67yflkWsFG+lv2nPqmBwp2rxdwx
         UEEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529707; x=1798134507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IS8Ewvh/dMpLbSWCO51t5KYqgAUw7ZJNaWL2NH02O8U=;
        b=xphZ5kDdRU6WnTMiTmZGu/+D4bdXJ/wGk7vod3t46aGdE+lERYQdoAV/rvhh0AFii5
         MXb22cUWet5JnrgZXCFcuzpoTGovbc55QfdymP/8AqJe+gsAAIX2sIMuka5773NYKahk
         8D2VXqa8l67aVo021XdOTEYnDWpRwH5ThLkaFgtnj/RzIcQVGTQmOOAMXrSIHZ1nh40L
         LC/bxQv5N4T2dj8CphGjw5wus71/KAec00miyCxOAlp4xf62MpngGkqB1yq1ZxtETIbu
         9xj+ukeqYAWVpVK2Za01pEk50mEpYinAoWKRG2nR/aFD96F5KrxDZxttciQaVTT/JsQV
         txSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529707; x=1798134507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IS8Ewvh/dMpLbSWCO51t5KYqgAUw7ZJNaWL2NH02O8U=;
        b=w2KeFap9UXSMANoxi3aNahXR8OWpHbEg2DCTlYE6Uv8yKZPda+JhQrrWM3SJynWD+O
         /Tj/TOHqp4aTn8x8pB3M+Rqkt4+H11DAehtQNyxI5QLv5d0XWn0vaY14qXOr8U4Z5h7c
         TEIhgJTjFethG3ef8HTq0/04nZ+lsW4cu54cUbPhfa8QqlhvTuKkQ3TDK8oN4EwAE/ty
         36498IiqZJxp5Bs+kvCSV3XZ75wzyZbAbutDSK1+RAVzHmaXGrcaZelw68MsdRUk4K9F
         pKOjxqfYD7500Cfk4/Dm7Auzf/BXydFHUmE007z6s+U01cGWczdDiOt3SaIHY5nQudht
         7J7g==
X-Forwarded-Encrypted: i=1; AL+hErHtFZAx/R7vEiyyB/v1n2yTRFNrMIje+wIwxy3ubtwsqtLGMxF+W6i/vFXMZL+iUikn8F1cyBCzXuI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4ZedzOeJU47Fpgi8QoiPkrkSvZsQkhRQbohLobnWia/1XkQCg
	K2clIZkL6mpRDwCFwyYI+ob0aF/KFTDRYiqiaIwdPEqCGMEeQuYeKztdXqw6+ZZiILrs5gUPC9c
	JpWr1jJkSxqhVAapLZvXWJcoyv9vleUU=
X-Gm-Gg: AZFdTZczdSIUtq/TwHDrpuApB9utg4NA+mVbCZE/9ZdzeKP8TTMkidCqEZDXJCYT4vo
	9KM/QliFg79WnqfWB5KJ5/bAC3ra2vKJpCuhQIVkHWmZ9cOzKxT/7cDr6KhpduGcTUP1Jw6/ie4
	smcEWzX7uc4+COlUaf5+Ali+A6dWK0REAMKB8DpJrwJbnHGjMH4tNxICT3RUCG/iYUAQUfGZhe9
	ZpqUm0pLZ439ZKrDUx9Jm6+elqX+y0rCcbXK7TgiV+I2r6JuVe5i5tU4zFUlQ0DoY+7q9MipSBe
	GtLEWbgK/dy7hDBioZ0HIevvSUEn04O1kUvRoH7MAl2Yb9PCFadG0aMfLES1ZPptedrNFiH0Oq6
	GjZUExhG6RaLUP+EJBD3FPR2O+YuoMQ48c1sMZlQPNHdCHSP0j1WXyVjnWw==
X-Received: by 2002:a17:906:7956:b0:c55:4202:ade0 with SMTP id
 a640c23a62f3a-c56a35a1a86mr204295666b.8.1797529707271; Thu, 17 Dec 2026
 09:48:27 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217113808.16536-1-zakinko@snowrabbit.org>
 <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org>
 <20261218-acl-reply-jlayton-1@snowrabbit.org> <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com>
 <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
In-Reply-To: <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
From: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Date: Thu, 17 Dec 2026 18:47:51 +0100
X-Gm-Features: Aa3M54r5gQFdzpBNGLQxl3rYsRCu1C0rinIUgOkzYVnA5yUNS6m-MWdOgCeSoiY
Message-ID: <CALWcw=FvoUpC_4RbGSeSDTW0-czCnyuitnYv4GwJyjZM-6=x_g@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
To: Chuck Lever <cel@kernel.org>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>, Jeff Layton <jlayton@kernel.org>, 
	linux-nfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, NeilBrown <neil@brown.name>, 
	Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
	Andreas Gruenbacher <agruenba@redhat.com>, "J. Bruce Fields" <bfields@fieldses.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:17=E2=80=AFPM Chuck Lever <cel@kernel.org> wrote:
>
>
>
> On Thu, Dec 17, 2026, at 12:04 PM, Takeshi Nishimura wrote:
> > On Thu, Dec 17, 2026 at 5:41=E2=80=AFPM Showta Ishizaki <zakinko@snowra=
bbit.org> wrote:
> >>
> >> On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
> >> > It might be more palatable to do this with export_operations instead=
 of
> >> > inode_operations. This mainly be of interest to nfsd anyway.
> >>
> >> Thank you for reading it. For these three patches on their own, I thin=
k
> >> you are right: nfsd is the only caller, and an export operation would =
do.
> >>
> >> I went with inode operations because of what I would like to send afte=
r
> >> this. One part has the VFS present system.nfs4_acl and its dacl and sa=
cl
> >> siblings from the same operations, so a local nfs4_getfacl sees what a
> >> client sees. The other has setattr_prepare() ask the filesystem, rathe=
r
> >> than the owner check, whether a chmod or chown is allowed when its ACL
> >> says so. AFS-style directory ACLs are the case I have in front of me:
> >> there a writer of the directory may chmod a file it does not own. Both
> >> need the inode, not the export.
> >>
> >> If you would rather keep it to nfsd until those are worth discussing, =
I
> >> can rework this round around export_operations.
> >>
> >> > Quite a few sashiko comments on this, fwiw. You should probably have=
 a
> >> > look.
> >>
> >> Thanks, I am going through them. Some are real, the ACL cache on the
> >> client in particular, and I will fix those before the next posting.
> >>
> >> > The main question I have is what your use case is. What are you
> >> > planning to do with this?
> >> >
> >> > Are you reexporting NFS from a 3rd party server with nfsd and want t=
o
> >> > pass through native v4 ACLs? Or are you doing this to get access to
> >> > native v4 acls with an out-of-tree filesystem like ZFS?
> >>
> >> The second. What I want is ZFS with its native ACLs exported by nfsd,
>
> A similar mechanism has already been proposed:
>
> https://lore.kernel.org/linux-nfs/20260224192438.25351-1-snitzer@kernel.o=
rg/
>
> And NAK'd:

Which mechanism, or API, would you recommend to implement NFSv4 ACL
access from nfsd to a Linux filesystem then?
--=20
Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
