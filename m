Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447030;
	b=YFMLzVSCk6mgUFN2s3Zj31/EymtQ5hG66iIdyVmXQQTylXn+eC68vZmQiG/36mtvJVoU
	 qX3MPT4pctKDlN3UiV9Q1aioZH1SVqEackYbzISM8cB752X7n4hUIk2thjTrUtXZl0PlG
	 xh/btUmmDx9D6mO+clD71m5dYQzj1iOTSRV56YbRZQJpeQIfBixI2Kdie93wKcEg+WLhO
	 EG3e6yK03Le5KdTIhXLj+bLgzmNIbRJVNZ5Nqua1wU5Q7UwzJpnZ4k5oPffso9k1qeMwI
	 aXovVTB59y44++MIexZ3Lp5ektstRDtMLuR0EtAT1lNHVru3wX5DtRWflyxjsaweqpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
	b=UvPVxcDDu4JiYrNQ7PG0lU8JEDuOq0EM1SWJwxWJc0paiX9VuzPJEUcBOBE2pO6UJb4P
	 VO0nU2DYvLvwbDCiGEcKR5RPapyftOfLXRFgxA7ao/6jbp0awNNIAyj0xwTb+GMwzynrg
	 5pBwpcjRb59OgPlJ6b7Bcj3V5EKpLvrszOHn9ThjqkIhmpXVuc4+SMNd+53m651S7krLV
	 owpSDH4W46xsPeGmkLPQXX3Fy+cfMfu+7GL1GGElEFel0TeZWiQBRQsH0slhimjXJxqbN
	 gxcJLJ2+9+cKhK6VCZG+aj6eMHwSlVnku8UlsrOBjS9dPbzpTwWK1oHiUljAMZB3trA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv2FvVwl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0887C606A320
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 18:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0887C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv2FvVwl
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2735453a12.1
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 10:50:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797447028; cv=none;
        d=google.com; s=arc-20260327;
        b=fS7cWxDMM2bOF1J33tqVuP4kGs64rfWPWLvorgGOfW98ZJsLi9hvkrn/2pkRpC8uHO
         W1Dmbt9lvgTm9qWJWthvUHUB73FRSFMxKkLDO6FWJFStx9JkXOgdaq8npkdJiY72Esrc
         Wohno6pNkSLv49WSi2tlHi8RyXRFrOknA8nw9qEAfafuJcjfz4nSWPHlnA58ANuZbSJR
         M13tYkYak4awEA/88DYmhPgOn3m1Z2JLWSA8H1iTBU04+qGiTDymqLH9oplSDnal4imn
         BAr7D8xT4ILIZUnKVOt3m32ce9OQW9iBZPIOszvJjBmypw0Ll0esaXNk63i77SI5I5yg
         qqIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
        fh=Rjx8lBE8yWffXfd7afRZHZzGFt0l/O9WA7Q2xBSWukU=;
        b=Wq6jmo+EKW+Ai1fi0V2jlvFxqyE0x5Nh7nXqAGm0LiaUPvP7DrlAEepiBgTa5PxcRS
         fOd3FxrVBfNuh7yGBJDHk6vTaG29bL1j66VXkxEikYrYoB2VxUOMWwWK2g0TGMQTj7Og
         b3gwYdY7Fb2VesIzVgN57NllPgaPrwJqyW//+L0nMCpwtqNwsFKack4hFMJrfGLvvq3N
         DSsAIjffJAnGP+lHqU08ezpZWaaR+Kx6omijrxxbU1fmYce49fp3YPyF9wtuYKle6h8Y
         zQyj9lAJUMPzMT6/zLakt1tnWgr+sXF7PR2vwJbTbaEjqsTw5eldvazenpkRR+cjuV9k
         O3cw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447028; x=1798051828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
        b=kv2FvVwlfSsilcN89X1YCdEqEPwp4zNMHqkW308o4PDmdT9Qukwzde7wC/OjcP4HQA
         MXDRgQI1UH/AC8kLGRIiK6WOXiLRCmHESo8e4qXE1DTs0+k9Bi3JH7p75OMnnOO+/R1d
         UQoQpaWtV7oW8jrePBr6n5uUTr9kvWLMPPyrGBfpy9UjUO/jH2tYhOmoRT40wQRx4yn6
         rkZXK27XWfbArco/O4wZXnGz60h76J6PoYHZyxKS33we//bh0VJGOSbngJuEv52WBf4a
         QsSdRYXsVfBzNYAnPmkQdTEzBsce4amxbDeHVr29p6DU1V0A59PNJQHmGUlu3rhyRYpv
         4cvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447028; x=1798051828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
        b=HVfzNkfROOSHA5BSd1Qvzp2ekcrCOPIPKo17BWVnn0CBMC46Dh2A2crreUqlqH5eNz
         ezMte4aCfbo9L+IeI7XhIKBQCpvxqA3B2enB4KLP20Psv6VuUpTzDNa04e/qG80Xherj
         EyHLAtV1QDOoqPQ/7IRTDy6ija+UkvElG6I0B0nhmaCEbyD3g0oo9L59Th9VTAfOD6Ui
         jZlX3FL53i2NPVRTO7SYqoXK3qABnDyWoFawJVImbtMURIz9G6Qi/EyLPFHN7rUcD/cA
         gPmp4TWXxlU17dSdI4gJkb7GcbCtZQm16GhoSVP2jTlbtJLXwIJ654niJ7LdQDzd1jc0
         75XQ==
X-Forwarded-Encrypted: i=1; AL+hErEo8bOwMajYEURvmJiL6u1TcXXyFDCFT63Sa52MgJm/BjK3IRRJmeDNnBiHgZGspzG0Z1JHRJXgFPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzhq5HAiPkVDwBMn05Z08J9mq+p6wIBPwAjuYOdOhNhiwq/bxV
	TOzwbG2Z4V4QM7etz98Zy+/h7FMveziv6mbftg2uIeqan5zgdaMZd/ELWWzi+hEjap4SBQINie+
	8bQhIVA8/FQEG144UrhaUtd9Ez4JtUE5zWh6IzwyGcw==
X-Gm-Gg: AZFdTZdOxv3thAS8S7SBoPMkCFHJGEcsLo2ezS97Btdu4gbamOOY70h+TNINuI+aA+V
	gyRYlnErpccJ/Q5/WfiMDBqQ3G7OZZbxUQorLYdS/Q6FfeSgjmdKFbNM52T6A/BYnUU4Oj9MkyE
	GMLX4NPd9KVBSXV9Td2y76QwdvXG8H/corCx75Woza912WN/57o6XogfpTG+KQHHxNR7X9iPqpA
	gVoQ8fDOBI2M41m3YRlAliDliqxJg7fRy5qEAY+GHFl/TkIZO3izfqAzFunw6DHPo3amsrq0P6S
	za/irfvY5rssHGB+JAYkOiRwDhHxc1r1QtxSzlkQvTCCfusgl8eAF9weo+mHGQ1csp8iEiWPVoG
	5bEm0K+QCl8M1W4DT3RfcAXYBPbcKdc0EEFTlvpsvHIpmABJnzAGyXY6hdoMQBLT4xAT8brTYHp
	yTumAEYDJ+oFqSdbA=
X-Received: by 2002:a05:6402:e96:b0:6bb:20c0:48f1 with SMTP id
 4fb4d7f45d1cf-6c96256028bmr2253835a12.31.1797447028095; Wed, 16 Dec 2026
 10:50:28 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214052929.3854084-0-zlang@kernel.org>
In-Reply-To: <20261214052929.3854084-0-zlang@kernel.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Wed, 16 Dec 2026 19:50:17 +0100
X-Gm-Features: Aa3M54qV3hicwXsrvsJu7lj6c49x5bDQn8AhZZM9cqf0ZG6xJQIVRLx5y4A63j4
Message-ID: <CAOQ4uxgf8wR+kvPNPoDy2mmXREqc2CsPKsc7tnhqeTaKjneOcA@mail.gmail.com>
Subject: Re: [PATCHSET 0/3] fstests: generalize overlay base fs architecture
 and add nfs support
To: Zorro Lang <zlang@kernel.org>
Cc: fstests@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 10:29=E2=80=AFPM Zorro Lang <zlang@kernel.org> wrot=
e:
>
> fstests currently supports managing an underlying base fs only for
> overlayfs, hardcoded around OVL_BASE_* (OVL_BASE_FSTYP, etc.) and
> FSTYP=3Doverlay checks.  This patchset upgrades that overlayfs-only
> mechanism into a generic upper/base fs architecture and uses it to
> add managed nfs support ('check --fs nfs').

Zorro,

I like this very much.
The generalization is so much nicer than all the scattered if overlay
conditions.

I won't really be able to review the patches one by one, but I skimmed
over the diffs of each patch set and they look very nice.

I also ran a quick overlay run and found no regressions compared
to the baseline, so feel free to add Test-by and/or Acked-by for the
overlayfs parts.


>
> The work is split into three series:
>
> - Part 1 (patches 1-8): Generalize the base fs config model.
>   Rename OVL_BASE_* to BASE_*, introduce a (FSTYP, BASE_FSTYP)
>   state machine (none/legacy/modern), and replace overlayfs-specific

nit:

#   upper fs     local fs       modern    fstests manages the base fs,

_is_base_fs_managed()
{
       [ "$(_base_fs_mode)" =3D=3D "modern" ]
}

Why not call it "managed" mode?

Up to you.

Thanks,
Amir.
