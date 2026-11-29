Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990957;
	b=O/0BTL62uyhVprIYuOMHUmh3CyhN2JiJ2r+hiGEy8bZEFB0mwqxkx2w+B3X0PmxMnRWH
	 qUSanPC6oZQWjP1HEb3Gkpu7fMgQSSTrVDqhaUFmWMQ7G5F2TR3KL00KeoGH4+gw7A9xv
	 hasAqvm/n7JlOWH0OxuOXB4gb8Pkke+Q2IMQHvcLHZkcuPyA33g/l+Vv0GULnFbcYN1Um
	 TawujpuZsvkA62PLajICuIoNVoAg8VlidcmvgPGf4OvWlQJUP+rOdS+JQ1uI9Dd/6c7vq
	 /xUCFh1ehICwqV56lMM8RHqQvy+6wG1JPFjwe4viXP7074dyk+zwKjt7TuAE12nfzfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
	b=cVzy9LzmFaR+gpk1bTMgZVgwpbG3ZBBNZXn7puW/hJsdU3TUFb55tXaKEfJApFKgJr+M
	 3Yl8O10sfs6GrwmcBpvVK2iGsBLhGcaWXrXSZc40tu5LSnp9Rm4Re8k9OaM06FSlXSo3V
	 3skrHFNbkCw9KdWmUNz4Y/N+D3rZvM+QsPpZNPgUEJbz+nXtV0p2DKPYoRHX7K47vZdau
	 ORPDw9bUnyAZKB+DA7HgvTBuJdXf2+v9EZeBOcirN65FaROfNTlML/z/IqXMEW5MhI1Dx
	 NpjwlGb86VFxZMa0SvpsNjX3Qf095GQG19TQwJXt8HVVPqNVPP2laqqu2npwEoLIkSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HoyBHa;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C1A606A32F
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 22:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C1A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HoyBHa
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491971ac844so8539047f8f.2
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 14:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990955; x=1796595755; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=s0HoyBHaorChJt8CZI3dS/c5vN26l0neITWJhWonFIKutLYeMpxvHGhW3Oe9ltfOo1
         Iw7a6N46Fv0iZrQk6Q/mP2CXY7TlKyWlH8QV4aDjSAEBqUJtXZwJX0UFB6PCHbG6yLbf
         qEtTCMG7n2whGWvvvTQWkrv/z75Ry2VT3y86BDGQG01fGayJ8F8JX3Li2vOm5JPzR0km
         nfscz5t+yNpiej3OSxyFuAEvHXDtj9Bh+Yb2bi5+2XI/4nJK7JkAjDme9vkFxAClkDzk
         XEo4L2KsipDMXkyVYNfhU0PfJ162LnrDCXCUSz+pvD1Aigg/SSDV/0uQmAeFqm6YO2yi
         jY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990955; x=1796595755;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=zs905LaF9keozIv2BGa1ovMeXnIbBnpN0mMgI31ctH2ZF88gNSzZI6gz+0FHFu+0eY
         zVvOHZ0sRglikX/80VXCPz6h5NuI5xwzpZpzPlh3cIHNrIVRF5Zz0F9uza7Ou86pS8DN
         kLvmAR3QfZ3Qvc5aAe8nyjrlB3Svu/H6Gh21px4krQyQbsTVmEoMtUOEqLsvpvNCei2k
         QiG6V7h3jYLZmIezbsUfjcbmPJS/htxeDSydQ0h1HxsM3sncqT2s2fehJ8+EVAdExnnt
         GIrPDfLnN26AKiNXHLeDTdc6frKOI8aXq65PGN2ee1am8SIbJEEB7Muin+38pPWmf2wP
         v8Qg==
X-Forwarded-Encrypted: i=1; AL+hErEfXo7HHyypR7EctojnwntV+BBVnUtokvDtPrGXnd7VNPoUM1lfICJn5uE6jsUxC5DlodY6a79h4tc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ObDxSgeKt0AspyIecHzsK2j3FLAtt+AUqyuyYSbgtlBYQtRaN
	+P/9yuxMXL42LhXuaWuSXYz4s7mwSPxavXIRK5CxVs1aaOEycJyqPzbE
X-Gm-Gg: AZFdTZdtwBi0lvSHEjHf+BbY0eTsPpOHkUpzkXB+XUExdvCX8GhR+p0oWNboFI7GzIi
	0bRqAkoPhDVOgBW2K0G7G+Plf4NvScv1Uyc7BiqHkITxbIB3I8xQ53j42WFMFrALEIuS1gr5Z8v
	eAqRJh+fiphnn9dCFk1PwY/hlN4mTjPMcni1VJc2GJE1nGv4niXz+CREjhEUUAUG6+HdtlLcf1l
	VrWTiypIT0QYQOfKm4H6NqmYHgiQq0SSwGQ09JlUYGBmMcsSX9VX9pNhJ1gghrpVfbZI8msmmJt
	rZHoypg7u5I9lLfkoUElNwCttfqh8p2G1KPlvNbh/oJzY2k+MpvqxqiynEZpOhCLtKkfuzNnMIY
	ZibafRKwC66pe0ISppu1XmX94r/g0yf+dlFByheZpCWYpJmlQnnaZ9FsF7w2QYE7NEIwIDIdZUL
	VHeGcO9M4Gr8wsmhSMfniDKEPxdnWjmXae3xBhIKgDe4dfkt8+tV1xvuTVunhxdSW2uK+DzXsQs
	1pNflmcYuwM1lFplPFSJJa3fhywEyyc7Vfg2oivlpTEbiIxK5OGJoh9ORnOHfz5c5ixLPpcd/U+
	m6g+YJMfs4s7JDXb70jE8m7sBCsyFVqZ+JqXAMQtcx4xAA8=
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr66472767f8f.6.1795990955122;
        Sun, 29 Nov 2026 14:22:35 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm59213157f8f.30.2026.11.29.14.22.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:22:34 -0800 (PST)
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
 boundary=3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 23:22:30 +0100
Message-Id: <DN81NODDHO4S.UOA1QW8CH6AQ@gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Amir Goldstein"
 <amir73il@gmail.com>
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
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
In-Reply-To: <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8


> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 9a8de4190133..a5cbec020f16 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -64,7 +64,8 @@ struct file_kattr {
>  	/* selectors: */
>  	bool	flags_valid:1;
>  	bool	fsx_valid:1;
> -	bool	has_masks:1;
> +	bool	has_masks:1;	/* struct has valid masks (get, only out) */
My bad, this comment should be only /* struct has valid masks */, since
it should be true when the struct has masks, not only on get.
> +	bool	use_masks:1;	/* equivalent to AT_FILEATTR_MASKS but for in-kernel =
calls (set, only in) */
>  };
> =20
>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __u=
ser *ufa);



--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawylpgAKCRDmj22qf5IG
XJ7BAQDo/S+5K5L/ZtrxHQzfeFPlYRREfbbpOAYiHHjqKRmPtAEA+BHoa2iu4SYD
GQj9TCbhCh8CeNW24x8sbsE+At/d6QI=
=byti
-----END PGP SIGNATURE-----

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f--
