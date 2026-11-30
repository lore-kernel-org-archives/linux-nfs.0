Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076154;
	b=aHNeC7Mx+UfM9RnlDnbiry4TjnN7KikjVsFX7gX2Drqq+tAMbr6lCZP/7tkNONGSZY3K
	 yDKV8OnLqO2wxwv7oXP2LQP29DMS952iwHJubuLUFW/O97su1c1zV9ibKRS/IyiyhL18C
	 y4tx+/UJaio55BSyXPf4j8UYZDt4sRV56EuP5+/GWgauvW3Dol4E0fHpRE9Mg/JmJMzFh
	 oNVbj5zVxulbUOQOMMgcHN+2VFSz3iv8LlzqyQYYqca4BQGfuiwcISloBqsI5kh/Kkw/A
	 ZswXu9UAQYup6pYmEc8qBx6NfIMFxLhdZYUtlM4Aza5z2MdvvnvpX6IO4Ve4WpRH4Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
	b=367fqMtO3HMrBDliFuIxlVzw+qPda/zQBVtTEBPVLKlCKY4hwWnebzGSoDnHLK7T/CRZ
	 LQpR1qdgfKxYo7S8i5mWszV62AV4T/c5nRZMMrgXMT5fxveNU4JKLfO1Rnr3lVCbTxgnG
	 30LVhnH4Ujr6gVyaTvNaNwRN2wmDypdgkUupE+vx1yIEZEZq92moLqeLS2W1y7Y619SZl
	 lD0J76iKMF6TCS/a5Gd3E89cU+jmxDJWNcMbeF3yeANEpAbzWceeR2YOWddB7HiacF/Yq
	 mXeWAmygUKNSsWTlYz0qDhHGrqidg6kC1EWz+/Oez1YcnfG20MIY4Q5xhzUEL4HiZDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WxYV+r5A;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FC9606A32E
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 22:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29FC9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WxYV+r5A
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so7490061f8f.3
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 14:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076152; x=1796680952; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
        b=WxYV+r5Akh1UgFcPEPH3AJe87Kk5EBKZZf0mZrZ54AxDyIAThcHOBGrRgI0DKPZFio
         yLJ+pjt1VO36RsUInUXZqMa8CYlpYAqiSyJMWq3osb3VnCja1psi46QpfWVv1uB9tA3y
         ZCb9HABhSY8cVbz/WZKMbk/H9OYjL/gMI8Dy0goV4yuGENep+Bnmr5TFDIssoFPWhKPn
         b5HBuSqfNnRArg7DCV0CREtZtV8GXsA7726vPJujxyreGWpkoeZNItUgAToojkc6YI8y
         HFZ6L7za97t8bozwQE/rxeCrYZBQRn1BJQS6jrA88Fw1Pck/StGHhWyiASKZ2hr7fBm/
         TzEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076152; x=1796680952;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
        b=SR3L+DOSVc8nfXEdNOQDxO2Nj4HYGCPtEbWn5k6Xxl8d2s5HBvW0UgjpGAKBYOrGhm
         2FZDdyK8zCcYaJFxFpprokKKLFSZ4q1/QKLCNFXs+lI4E8tL+ms4YgxiG0IJK4PgMGoh
         V2mZfXTslSVSMoTVGZGcLiccOa7pTHlqIMxqWNd9EMyfi8qaBs8fhYhv04u2gEGuiazJ
         tVaoIxUeIiLjxbVP1mxevOr1ixzowykRE24vKIjEcbuE763pI989S7Ht6njaMqxuBcly
         JXS4zF/S7s4btRukhbQYl3K4wdB0wlxI5lg7/PBEZjwSI6951Ts8EpidQQhVUqY2jhz2
         hQSg==
X-Forwarded-Encrypted: i=1; AL+hErGwU3VVlcUWuHoarhM+R7gVHl0qkziyDbYEkuxcdDWt685rDBszad7yzAa7b6r5tBfTaoplwq7K++w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9m2w6rKbRWwFu5O3b3vdAi7dPQHOEeMQI0oZLqeB1T8Hg8W67P
	pI9w3vI1+XVOaGZ8UXHvpXefe36uM/Hs9wcWWIZwBySfwCrxebhWgAFq
X-Gm-Gg: AZFdTZd6p3eprHki9Wf2wsVkUoVNap4t66zHsJml64x2cQbD/oAg+hZm/uhtI1NmuC1
	CdnB+v4WxEHfAarVgl05/XKqy1kzXcfvuXZOmBCL+UYi2GBsRGRgKR3ohPUyjcTRoiuRnHa9EsS
	H7rBTRvETrlmfyqT7p8Wo3HED3LQO5JsNVQGc6He5S5eDkRHj24w7xLLKPbDD5SUrLkaZr0rsXp
	6MMU8FiO5cBhkZdwh26ND9tiKSFbTDZp0IISCSDHNetWWObresIpMNxK6AVNdh4bxSBD1aXOKp+
	FLDf/5fwpWS+3CuSCP5EeMFmWWDGSy3AfOfb7pO6m29AlFsuO0fm7Svna+uWUecgCwxLccSkOY+
	Lc5NYOhtr34nrXEz1DNGAYvwb78EijpEY5YzqKgnLL82rf2fpg5UqnmDIyMQS46DW4iDgdQ7ley
	CRCJDL4bhTAji4vKSJUdPNveyS/Hcq8i240PLX6pIHg3mrCOLM9hLh7OAPxRTggvFpYHVNuM87u
	7DVX3IPy7lNs30z7kwQlF927jUmMZklNcf29OEFrYmJNTz4n8YY8ZW3i5RorNCDVdy1OzXAC7oK
	12sYYvdLPWjhiO57veUg5g3vcA==
X-Received: by 2002:adf:e189:0:b0:4b7:6a63:89b2 with SMTP id ffacd0b85a97d-4b76a638a20mr45411239f8f.20.1796076152234;
        Mon, 30 Nov 2026 14:02:32 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm67690706f8f.48.2026.11.30.14.02.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:02:31 -0800 (PST)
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
 boundary=c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 23:02:27 +0100
Message-Id: <DN8VUVEJQ98V.76UKE5S7N78E@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
 "Christoph Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Lauri Gates" <lauri.gates@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
 <20261130194435.61572-1-lauri.gates@gmail.com>
In-Reply-To: <20261130194435.61572-1-lauri.gates@gmail.com>

--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 8:44 PM CET, Lauri Gates wrote:
> On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
>> Hi, can you try with this diff and setting both get_only_masks and
>> has_masks to true in ocfs2's code?
>
> Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
> flags again, so the may-share series can drop its VFS patch.
>
> One case broke: on a reflinked ocfs2 file, file_setattr() with
> AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
> NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
> old_ma->fsx_xflags, which then include the read-only may-share bit. That
> bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
> where fileattr_has_fsx() rejects the request.
>
> Could you fold something like this into v4?
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
>  	/* RMW filesystems expect to not have any globally read-only flag. */
>  	new_xflags &=3D ~FS_XFLAG_RDONLY_MASK;
> +	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
> +	new_xflags &=3D FS_XFLAGS_MASK | FS_XFLAG_PROJID;
> =20
>  	new_flags =3D xflags_to_flags(new_xflags);
>
> PROJID stays because the code below reads it before stripping it.

Right, that can even be folded in the previous line when using the new
FS_XFLAGS_FSXATTR_RW_MASK (or FS_XFLAGS_NOMASK_RW) by just clamping
new_flags to that macro.

We could actually also remove PROJID there, since the if below checks it
against fa->fsx_xflags and not new_flags, but semantically it's not the
best.

> With that line added, all my checks pass on xfs, ocfs2, overlayfs
> metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
> rw_mask returning -EINVAL as in your tree), the may-share series
> without its VFS patch; x86_64 under QEMU.

Thanks,
koraynilay

>
> Thanks,
> Lauri



--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw3ycwAKCRDmj22qf5IG
XCDwAQCawhmQb9wokKU2YhXgBRuRWN6CMAo6ZWyio553HzU5DgEA3127OOeNtVXi
Vq461+7bbvacx+20C/0RHLM5icY06Ac=
=2lYE
-----END PGP SIGNATURE-----

--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54--
