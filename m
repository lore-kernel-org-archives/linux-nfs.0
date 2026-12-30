Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798617772;
	b=O0KTDGb4USd6duZi4z6xEhlayYhb1zOdfc3m3iwnqwd1Tywx8b+S5BrYb+Z/POLab/b3
	 9W+SOBrD1IXVOXX4yKSAjHXxz6cs5sc5afSQ/35aOVHWJ4sVjcesNAFcPG/xP7Pwjtpm9
	 Gbie7vB8vleSnLU7T6/3ma0OaVAGQZBqOgK2EmFRp2yaMe8UIUrgWE1C6E6Suh3qJJLqR
	 1SQc2mIwLz7aVPF8QetgmAXp/IVsjRiwYoq2HO57hcN53gzaDiDEms4TKxVszq6GyOk9e
	 jYnGR4VFuuoyroMK5ve/NuRn7VhKt80mRAkWliXMmsZNZ1HS5OpvTjyB82497/5hoqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SZJoYTbkS0KYxot2v45f+CgixMuizr54K/XjxA93Uy0=;
	b=2TqVPXfgB7eYhkX2N061cKzhVjNd3ue6GQFbNLBPJVlKci5LWi//TPpggMCevql5in36
	 L+QWNTvbCiSJnuNfqzgaRXfvozHsojPwGjJ7PcWl64IpT+tjt/ALb/7mJuyVAShy13C6x
	 16BoHSdICduPoz0AsXzEIYlV1G+PleIqYZ+1VbhZydY0Wr9MRwEM1zywVY0vj457+BRJ9
	 EspqozIOJ5DQJ684jHqZEIfFu58P0n25kQNKSomQVJv6Gc9gvydFVXwQ23GlLe/KUaWOr
	 qCaEdFkJhw5znqW3cQGtrDfz/F/zdG1sWw+m4rvYt6vCfkGaKgH2s3aDVc1tnX4DReA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=etKcivCC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0B6606A68F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 08:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F0B6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=etKcivCC
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-451a49abd8aso3947012fac.3
        for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 00:02:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798617771; cv=none;
        d=google.com; s=arc-20260327;
        b=pHKXpteO13fwBIWUy3ZEHS0oyo8HXSw1ff98ZjpEzWhwNuhGnyhMPWMCAP6wRSE2oF
         hUVNWYEJBMvc5QqJ+05/eoVAupCiXBi8b8yMbHAXv3zuRth9BqYYybVphuRE8auYcxNz
         iLerK+7rhpeyZQOr0y+ybsnCdx/lVgRYaBZDB1dbY+ezdijjdgJa/diQ6yDobrK1GIT0
         dB+GhQ00sqZdIFcyoMdhIMh4S26zs+Qbmue+VBuPWSmBOOOIRnheWqGLVtPusCPaEcf9
         30bSVqmaaX80h+5QGRqU46AzEMK6ct70AfiN8XzJSMHmchfhCY+2OCNQth9kFYnDvmtM
         /+xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SZJoYTbkS0KYxot2v45f+CgixMuizr54K/XjxA93Uy0=;
        fh=HDS1+WkkLJHnLRrrmlqMw2RSslL+fx3j2t4wlih4ftU=;
        b=TkSZhG7xKGZp/LR9qQAemuDsHTqQ+/xJmM9h8U0gF1jjrW1asHPSRILlmIBWFBDT9v
         tz7QX9v4/1HNxR4WxFhRrkY2cE+4TGNFTgCyB1HmsGG3/5/2OHHAunw0fSIETPW12Q5Y
         vYqISM1CdC9Qlxbyy4wzwu0ihBNFXVxTOEa+Wmyfb+91XV7TnY1Fqh8neXQPGebCj/UA
         usHdMzWGgb8z0lhM6mg2Gs5M4wT6FZTinfg3yuEjtOCqfBJE4REYjdRvkiqKmaMSiQEw
         jLDdcZpHmXI5gQB50u7BvL2oPKplb2tkQk/LpEFw81j7WFIcFNfGyHBnaSa+6YZr1aHr
         XvzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617771; x=1799222571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SZJoYTbkS0KYxot2v45f+CgixMuizr54K/XjxA93Uy0=;
        b=etKcivCCppEHk4U6dY7Rxdfl6xQLzmdS9At+2fd5lo7EGsgJnj4CjFkdxhDm+RgOrG
         v52yEre1+v4ONgC9JfVzwXU9291TvSHvCREvwjBOV6YRXyvajBjQi+usIWMKYeud5ooW
         UZGHzcRgeDCBsc9m/dfSRtd8vjGSESv9aKeEWbCYOgDdHdyBDrLHa7qQH9To4BuOZACr
         NHKkeQGU6+PkSsuKs6n0ps1pj7gBgeIc2QNHuYoypFdRu/Z+tshcXqGj1Q5brh3Rw+0+
         oJwIiqkBZS9IitshFjWsUKeEF/SVWF/o5vbELEPjB6YV5PUSLemUrLsEXGKutHKBjIC1
         eUxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617771; x=1799222571;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SZJoYTbkS0KYxot2v45f+CgixMuizr54K/XjxA93Uy0=;
        b=Yd9ubTTwAbrZ7zGCpP3B82UDayklHE1lgDkCOtk2ZCjcFSnPEIFbD3zUykN5NWfBeS
         I0jIav4+sSB6h3MZlhGXbfbTPY4Fj0TKk0JKskuew+7/FzyEaAjeubDDHWWDgWLRpyuu
         +u0iVliqr88Ujs5BDYEbrh04QcJ/MNK0tiAngGkdrbVdhQzzPhCqQa/GHFu6PiFC49Sm
         3tCYhEHTN4XiWXbtgOseAWbzfFaoTI2mKTW/USAqcQPB8PqeG6k7+TQga66W9KeXwanS
         ds3k5yj1zGHamo9bRuBfmy8i5vj0bTZ8PdMOaZkwllpAIJYF9v9GRDm2tfQFvgGpexD+
         +kjA==
X-Forwarded-Encrypted: i=1; AL+hErEtAUXcXMKcMp/ASQJErBgjh8ey3TPUa64OwzLCX6Ffm8WyU+DKZwFmORlCKdwxFf/cUsFz0eqIeyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO0S+VOSySjpf58kg40YxP2gIbWifhwZq4eAFDEDOk1iM0BmnN
	/4XrfWiUtbZ+pHTcU1V1NSY4KhYh80DQLe+xh3ZQWZOZWuBqrgmCB2cZMXRkMbuJrvHbbv2w4WW
	CiVM4v4DXbgyfmgIinP29KOTHeOnZWBe0uQ==
X-Gm-Gg: AZFdTZfqCM06UJ7HEdzea/h3AOY8HDCDCTYjUeFa5nqSCjkUqvgTUV8pG9XxnkCGcZt
	fiHoJ62KCkDn7G+IeeJ3e9b9wHM/iHSQpdv58vEpDgkoaCyx8Pw/lJJgXwo7sX+53PUkZo7esMB
	DKh+a2117NnvFZVQHawFqDsHg3TbB3/n+7fhhu3hiaKJ21QhedtygD+bVTF0/gTk/uMVzuhjEGi
	jaEhIMpC5YWv9JX377SSFhil8AaxKKaqpQj1NKt6AmJP58Ww5gvrSA65x8b455tRGDCgDgphP8E
	+M/2fy8bkfPdwn8Wkqaw+BcUzP/4Pdhm2AM2Xg/FymMTj37YzxrzugdRDyVJ1HZ6gRWmMJWrXEr
	t6J0zmc/UwvgF4TckYU2dA5xtB0H6azE0vSIBLi/qpq0n3AZS/8FZsxonG75EzeGgtEuy1jV4mw
	flRotV
X-Received: by 2002:a05:6870:be8c:b0:519:3cf8:f80d with SMTP id
 586e51a60fabf-51a71adf205mr19284364fac.3.1798617771039; Wed, 30 Dec 2026
 00:02:51 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228143238.2810738-1-zlang@kernel.org> <CALXu0UfH+OxT4JtxGMJLNNRMGeVNcb_svcosmpRUdz8dY8MkSg@mail.gmail.com>
 <CADVQ27q1sderwa8pqb2_u6C8DPeSq=aw4rBKSFNzL+Ug97hf-w@mail.gmail.com>
In-Reply-To: <CADVQ27q1sderwa8pqb2_u6C8DPeSq=aw4rBKSFNzL+Ug97hf-w@mail.gmail.com>
From: Cedric Blancher <cedric.blancher@gmail.com>
Date: Wed, 30 Dec 2026 09:02:00 +0100
X-Gm-Features: Aa3M54q0NX5ti6cBd7Zs4d4M2ZjLiVbS98ZJ3TPktuqxGhlqYRTfjJGVGNQyjXs
Message-ID: <CALXu0Udh9XvX2=hA0dnZMAeGVLt7LyegdRmdeDfgZpjS=5GC+g@mail.gmail.com>
Subject: Re: Linux NFSv4.1 client, only one backchannel? Re: [pynfs RFC PATCH]
 server41tests: test CREATE_SESSION forechannel slot minimums
To: Zorro Lang <zorro.lang@gmail.com>
Cc: calum.mackay@cdmnet.org, Jeff Layton <jlayton@kernel.org>, 
	Chuck Lever <cel@kernel.org>, Linux NFS Mailing List <linux-nfs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 29 Dec 2026 at 19:38, Zorro Lang <zorro.lang@gmail.com> wrote:
>
> On Tue, Dec 29, 2026 at 6:47=E2=80=AFPM Cedric Blancher
> <cedric.blancher@gmail.com> wrote:
> >
> > On Mon, 28 Dec 2026 at 15:32, Zorro Lang <zlang@kernel.org> wrote:
> > >
> > > Add min_slots-gated tests for servers enforcing a minimum forechannel
> > > slot count, plus a backchannel case in the create_session all group.
> > >
> > > Per RFC 8881 Section 18.36.3 a server may change the forechannel
> > > ca_maxrequests value in either direction, so a server enforcing a
> > > minimum raises a request for zero or one slot to at least two instead
> > > of rejecting it:
> > >
> > >  * CSESS30 (zero slots): NFS4_OK with ca_maxrequests >=3D 2
> > >    (min_slots flag).
> > >  * CSESS31 (one slot): NFS4_OK with ca_maxrequests >=3D 2
> > >    (min_slots flag).
> > >  * CSESS32 (two slots): NFS4_OK with ca_maxrequests =3D=3D 2, guardin=
g
> > >    against a server that ignores ca_maxrequests entirely
> > >    (min_slots flag).
> > >  * CSESS33 (one backchannel slot): NFS4_OK with
> > >    CREATE_SESSION4_FLAG_CONN_BACK_CHAN set and a backchannel
> > >    ca_maxrequests =3D=3D 1 (create_session all flag); Linux clients
> > >    request one backchannel slot by default, so a server must not
> > >    over-restrict the backchannel.
> >
> > Why do Linux clients only request one backchannel? I thought the Linux
> > client supports more than one backchannel?
>
> Hi Ced,
>
> Sorry if my wording was ambiguous, I meant one backchannel *slot*
> (ca_maxrequests =3D=3D 1 on the session's backchannel), not a single
> backchannel.

Thanks for clarifying it.

However this leads to the question:
Does the Linux client not support multiple backchannel slots? Or is
only the Linux server capable of supporting multiple backchannel
slots?

Ced
--=20
Cedric Blancher <cedric.blancher@gmail.com>
[https://plus.google.com/u/0/+CedricBlancher/]
Institute Pasteur
