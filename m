Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989890;
	b=rhYjLZE+XtV61v2ZaDmdLFm/PeiYsAfgBkhCEWtjiI9lKXIOBy7R1d6Yczqz8uM9FTZO
	 RUfCZ1PENCRDxsCsq91ATSDK1Fgy2aSheME4c8vBjjJtBZ/Es8oD98lSgCX2Gfc5zqzg9
	 4ftCw8pREgAvvRj0ponP5WlOFIFmjDmhXCrmM4efzHtOv/V0UOi3qsizlN5/6fOHky+uu
	 fiufP1OPNn2N6CI3C0uJ8aAL1ghVORsO77xO5k8Uc0tag6Ns8c4ZB7s4TQbyEA3g+zReu
	 nJ0V2pebm2GQNGXQkHA6bHF1fY//l+YbPI1cUulBCWSJkAs2OYaeo97ibKP/yZ1lrVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=AjaeJzRkbAl6H/AV+0KDVH4oAvc+VPpjx3jGy6j6Nsg=;
	b=b4gScfjKAsSLNFbGpC3n2aNqFewbbUwDDrsWTKsTuu5WSM0MWqetQMdkTQrVWPfmBqbN
	 WyPtNHeITfSany3cfC+ALuLWAljwOCFSz5YVbBumDCt383D+YDWBK73Lvard030B6UNxi
	 Ki5x19AZH4dUNOjEWBYnsLVXtEWdQZuSvEPDKNoXCavoJoGzKRR2/dONc48IfkDG66gZ+
	 ayykvIKcgf11qRYIg37pcXDMlaoCDlU0XxEf6FgJe17OitOtpi0uYJmeXIs5UGNgJh07c
	 2mLozWRinn9cTXh0eWlAebrWj6E/3y/htjyjp/96R5/FgzK7qG0WZ/eLfOsv+r+t5Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CtF5TZa6;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3B9606A31C
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 22:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA3B9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CtF5TZa6
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6b1afdf5196so3774932eaf.2
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 14:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795989888; x=1796594688; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AjaeJzRkbAl6H/AV+0KDVH4oAvc+VPpjx3jGy6j6Nsg=;
        b=CtF5TZa6S5pbv+QM8GK6ndkaW7cta2gUXFeH6wHO3hnfGGC8U6n6kfNKf4WBpLa5xC
         xpPKGyKJAyOQszpgk8D09Vcn3weEB46VJX6UT0LSuDQF9cwDwzTMqPLcZKGQsUZgG9kh
         DtM4u9IjbeqJjt02uh4zD6s8kIh4cXLyx3zV+Z/VV7dBHjNz/piQ7UuBFMwtJXf3BPj9
         wgMjqLg6K+5Pe06X8JEl1clXAK5KBIxtv69mAM95dV20uOo+uAeMl98+n1/PxKRo/T+O
         F2qp4KCvYsk+elVFZDc9SYtasb8jRQuPsoa4q4AsOAw56OdKguHqCBUlmXjN3ekY/iwi
         929Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795989888; x=1796594688;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AjaeJzRkbAl6H/AV+0KDVH4oAvc+VPpjx3jGy6j6Nsg=;
        b=OZV+cNPgv3/xlKaO7WnOIzFnBrXr3zQg4LEX3NWqseh6lTV0vJtGgA7pf3CmHnrJU3
         lyKIuVg+W+YfYQfvYD3rw7zYoZZHItOhiEsMk8UvwG6jOoi+0FGTV8ShVaDsGiarWU/u
         s2igeGprKZ/sNxpLbW6/Rs7ph+Bp56ujsmfJ/hm5ybGMCt9Pw5/ibWlm6QuG4TBGbBsc
         8D0p05QNQUsgls95Ib//1UqyDyKnFgz1uVac141XJyw42DMxX4UGoPZZ8JsTuvOVyKfz
         V+yPSYFJj/O00OwhETBaV2yFDl3JDx8H13Y/FjTh9RumiMu3eUsL0I0nAtLZ5VK3GZvu
         txGw==
X-Forwarded-Encrypted: i=1; AL+hErEhTIuW02Cf2lVx91NraFG3POYbZTbAi9Tr1Ac0QZSLC2c6DZo6pNg5CzK70VvTruRip62SwM3zhYg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eF8ChOv0YquTbZS8XAYyvs45umHRqu2RK7QmIJIBj/z3q/NMX
	JRz7t1zVOOwFW/UvpOsqDVIwG72raYhZ7v0llQQVSuinrfmp9etdK/OcuZuu
X-Gm-Gg: AZFdTZcic81vPa2OGPNLBMBEOLRN4rLCfXp1z84vj7zYpt64vGeYt1owae1kaP/Mix0
	1RdTYFcJr/MJKuij/2OcS5RTbrVbPLibeMykZnaDpeJ+KQd1+lJ9sqwZzsJAQgcrUq+hSgC6Tw5
	IlGYgJE59l6kTQC6y6iLMFZHsXiWBnW65p2z2RuEBfz0R8HnXN/JAxJxnNtiWqMf75Np0pdVW9n
	s9O21ih58zN1kWqf5MOFe+lUERTApHsFHOQbp7VQSvsjkPQXP5A6WCUa5lS4Ci9T4ef/C0hLxHE
	rcTurDvETez/wpJtHisj4QF9Fd+ZZYQjoxYaWZLSlysLHhMk6JdKCPj5CuKYo+KVFQbxUcK5jbh
	s2KeViFgU7UhvzAqsONhdbK7g08NCh1tl8BwUw1SpeDJ9UdoEhfHvlPIel5eLUr81CzdKySH3g5
	ol8OwWnxcXNTQ6lHdjCzJhJoKDbRRNkQ+19CI67vhPyZufDnMSEPJSIX6AbWvNCQ0LSkrXABbT7
	iybKu/funNFadTTLVCMNVWcL83Vh1AEzDKmUvGRTbrLLl3JXsqNc5EsE4n9s2GgRabBAI7vSq60
	1Y47BaEn6PiWrqCfedVhp3HJLXu5AzWkBrqqCR4XnhdHrwGfE43fMFPjjwmW1MLTuPNgBHyIYPT
	HvCDV1gq70a7eg+Ilps2eFU3OjNm89l4+QUqi+riDwhwPzJPrREJokpg1y2l+EpDfDo3SGkrCbo
	WjAfDk5w7+3zsgpEgmRKv/DTtVpT2DXLMs1AE=
X-Received: by 2002:a05:6820:a747:10b0:6b3:bb82:2736 with SMTP id 006d021491bc7-71b3942ed27mr18673079eaf.17.1795989888577;
        Sun, 29 Nov 2026 14:04:48 -0800 (PST)
Received: from [192.168.75.157] (162-232-235-235.lightspeed.livnmi.sbcglobal.net. [162.232.235.235])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b3806ef20sm21064317eaf.7.2026.11.29.14.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:04:47 -0800 (PST)
Message-ID: <413396f84dc887a43ccd3a752cd78ad58b7c1670.camel@gmail.com>
Subject: Re: [PATCH] NFSv4: fix bitmap length check in decode_bitmap()
From: Trond Myklebust <trondmy@gmail.com>
To: zhugl3@xiaopeng.com
Cc: anna@kernel.org, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, 	liuwb@xiaopeng.com
Date: Sun, 29 Nov 2026 17:04:46 -0500
In-Reply-To: <20261012090834.920912-1-zhugl3@xiaopeng.com>
References: <20261012090834.920912-1-zhugl3@xiaopeng.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 12 Oct 2026 17:08:34 +0800, Guanglei Zhu <zhugl3@xiaopeng.com>
wrote:
> Reject attrlen values larger than 3, the size of the bitmap array.

The wrap is real, but bitmap4 is a variable length array, and a
well-formed bitmap with four or more words, for instance one with
trailing zero words, is legal.  The current code accepts such a bitmap
in
CB_GETATTR and CB_RECALL_ANY, and ignores the words past bitmap[2].

[ ... ]

> + /* bitmap[] has only 3 words; also stops attrlen<<2 from wrapping
*/
> + if (unlikely(attrlen > 3))
> + return htonl(NFS4ERR_BADXDR);

Doesn't this make both of those callbacks fail with NFS4ERR_BADXDR for
such a bitmap?

Could the length be bounded without rejecting long bitmaps instead?
xdr_stream_decode_uint32_array() checks the count against
SIZE_MAX / sizeof(__be32) before it calls xdr_inline_decode(), and
returns
-EMSGSIZE for an array longer than the destination.  decode_bitmap4()
in
fs/nfs/nfs4xdr.c already treats that -EMSGSIZE as success.

Anna is also reworking this function in "NFS: Modernize the callback
decode_bitmap() function", and has said that her v2 will keep the
current
behaviour for long bitmaps, so the two changes would need to be
reconciled.

[ ... ]

I've dropped this from my testing branch for now.

On Mon, Oct 12, 2026 05:08 AM, Guanglei Zhu <zhugl3@xiaopeng.com>
wrote:
> decode_bitmap() reads attrlen from the callback message and passes
> attrlen << 2 to xdr_inline_decode() as the number of bytes to
> consume.=C2=A0 The shift is done in 32-bit arithmetic, so an attrlen of
> 0x40000000 wraps to zero, the bounds check in
> __xdr_inline_decode() passes, and the subsequent reads of
> bitmap[0..2] walk up to 12 bytes past the end of the received
> buffer.
>=20
> Reject attrlen values larger than 3, the size of the bitmap array.
>=20
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
> ---
> Verified with an ASAN build of an exact user-space replica of
> decode_bitmap() and __xdr_inline_decode(): attrlen=3D0x40000000 with
> the message ending right after the attrlen word results in a
> heap-buffer-overflow READ of size 4, 0 bytes after the allocation.
>=20
> =C2=A0fs/nfs/callback_xdr.c | 3 +++
> =C2=A01 file changed, 3 insertions(+)
>=20
> diff --git a/fs/nfs/callback_xdr.c b/fs/nfs/callback_xdr.c
> index 88e1af0fd..bea967e0c 100644
> --- a/fs/nfs/callback_xdr.c
> +++ b/fs/nfs/callback_xdr.c
> @@ -109,6 +109,9 @@ static __be32 decode_bitmap(struct xdr_stream
> *xdr, uint32_t *bitmap)
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (unlikely(p =3D=3D NULL))
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return htonl(NFS4=
ERR_RESOURCE);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 attrlen =3D ntohl(*p);
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0/* bitmap[] has only 3 words; also stops attr=
len<<2 from
> wrapping */
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (unlikely(attrlen > 3))
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return htonl(NFS4=
ERR_BADXDR);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 p =3D xdr_inline_decode(xdr, attrlen << 2);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (unlikely(p =3D=3D NULL))
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return htonl(NFS4=
ERR_RESOURCE);
> --=20
> 2.43.0
>=20

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
