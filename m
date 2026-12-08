Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759647;
	b=gYhG8/Y3xfO6uPOsBAu8SdE/bjjf0jULnp5r2OOVhyKmMv2whrdMVqXPZ4oRK6+rZQ32
	 pQq7id5KHtiROuM7VNKnvTY6Y7XVMKQNA5hWHFnN5mI7ibQscyH7rHF/BKCmvG0fOPvZx
	 OcR4/TM4ln2+unCXNjIgNSoG7srX/pKwxWrzNrnNjlMLT9S3nKoe7JwMJa8mw6YDrjNvS
	 pfdir65YSmp76DB8Jsixw8wpko3IuW1y4RToU3R7xs6FcFM9zxDOWOe6X3fXBiUsreCrf
	 qcBoMSkNVHwH/DGI0q+wb22vtQOdTiH6JZ8f8vbOOpJP/MxhTZFKO+9VxINmwWTwzTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
	b=n9YrNaIC08ERhrUy7zS2zEQNv9KmKujkuOjydTFbbSGBoYoYoiskBYaqHXHifueKrwJm
	 kTb0IKedxGB20u0DyuRh+V07aU0/CpvPBCawd7CqZtW0zatL2Ymi2haYnpEmkrtQnh700
	 ERiy7s9/JqkRq6+0NWz61t9KLnAdiXvuS/JiS7HfO621/CacQxVPOsWPKWWO9EB/cY/65
	 PmwzAKnBmwzKRI3Y7pUfL3J4zOvrYTK7GVI0zFE+oesU0m3cgk4ue3dTK00SNN+7t79UP
	 Vl52l95U70ULmVgCaoLl5BCynkn4dlFWH7n+b2d75ZK2u6KT852ipjrOMG2ymXtykKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6EA606A336
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 19:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6EA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso1299755e9.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 11:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759646; x=1797364446; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=IaPRil0Ng/YAEvyYllfqek+eCSU70MLzzjPX9fyX556RVRKCQjVmtoYrYDyVEyHjsn
         BVZ4qtryL8xpJn9sGc0EFIwvk5WuGiT0IqeE/+e/bI2IHBDpt9jmDEiRIMa6SFYX4Wql
         Hst6kn/hgouOVo4mPXunW1lLMUC8a+dw/ZeU/UfurHZJpSgWvbesLhlLlV5WfDSgbZpt
         H784DmMvRIPGKJNmeSfqaNec2LFMgpfq987mJLg4JdWyq9W2XdokmkBjFeAZIEkKQ3pm
         CsvR9sWgvW+Q6OZSTZkdYE/pGVyJ2Y4chDu6IVAQHbB87J5+r7Wyj82Cq1pPoO0jm4xV
         fPYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759646; x=1797364446;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=RvVz2rEqYTer8YeQ01SvYT5wFlpiHgGd2Dy82IoThhSm7cT2uIWU2/6PnqgEY0RYmq
         bo4BPTubLmpqcwYCa1iJeLr1fkR9+K/KshUS1x89vBdn+GqDqTovQNIBI3SP0jFkfMB5
         oL9w+liDM0mbCYK8bH8JrZYjcYmNV+JiTLvUfLGEKQTD2ebisrewo/XGPRjr6+H1K4bA
         BhBo19NGfpVkv8OtPU5Scr3k2jEfTbqBYafT3c9ELbueWxAuXLLHS3RbB3KGVjmc+fB0
         42XJw8Z8G0HnoRZMiAllga1l7usfOw4wZqCpijsduU4GdzQroJk+9CP6OqBK1X8i7ubW
         jJWA==
X-Forwarded-Encrypted: i=1; AL+hErGkAJ26gfeCPAeWuwjgffx4HgpyyVhSbnCtdjzXnx0p3BR2Lsl7n97oeTAY7goje2w1l1VSeDopOSI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eKTVStXy38iUE20675gpUgQ68KUJkqjORujdbdIA45wUK7NUr
	7D4igpyGEWSz/wx2RNhj7WbvQxXCOYKLo70Yz2yiMFyT2cw7UJ6WvoWS
X-Gm-Gg: AZFdTZePjvU4kDmpFRogszXfc+IWzcTr/bByQh1i3Seb+mEWCsbXpLsY7yLqn4RfKXE
	T+OwJOYsAXVcHjiWt0foDCWnZu87G49CswiCP3LKNjSBXedJojCQge1rDWCvyCtWs6aop6TXLHC
	cOVYE63GSPf2alhDQtsSatRN3D99Lb97ovfxC9DIASBmJryFYVIdRZ2sl1yoFLDmk2fJKCqAHG8
	LHKF/Raa3Z+SYbMLFpwSUBH6xkSX20PM8JrYQ9CsVWH5vhKFKQ7UnXLWPlr2MVa5W0QuhA7ujaS
	tws3PJX2o7dun9S8T09e37V4SWw1j2wy1oIbaCArd4PNc1UFiFfZDrRxxd1d50ZaOZWpLOAA95Q
	Ol2DkkrCkJnP5Zv9ZrF8KBOEqRiw+g3LuMVlehIteA7F86p0CfyYNTYvC/ShHPdK7lh8TAG5NDq
	d9ORgS22BfftDraKMJ/5SZ4grDlgJ/uWOoRXliwT+4VnSD1crIUtEQJt5rzHAuJoyf+IGW01KXG
	+Sq8MXAfp9J6snN8kLSK11C/vrrWSNxtMH12l+uuTT8CCgu0DSrez6pHDJGSKy2l/8XRkAzLquQ
	n8FuekDnIewzFIH+3x+9QMdUUw==
X-Received: by 2002:a05:600c:3489:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bc0ecc5628mr7053525e9.2.1796759645540;
        Tue, 08 Dec 2026 11:54:05 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm870728f8f.19.2026.12.08.11.54.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:54:04 -0800 (PST)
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
 boundary=2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 08 Dec 2026 20:54:01 +0100
Message-Id: <DNFM4W2RM276.UN05XYTP6XMG@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Theodore Y .
 Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander Viro"
 <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J
 . Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, "Lauri
 Gates" <lauri.gates@gmail.com>, "Christoph Hellwig" <hch@infradead.org>,
 "Dave Chinner" <dgc@kernel.org>, <linux-btrfs@vger.kernel.org>,
 <linux-xfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <ntfs@lists.linux.dev>,
 <linux-nfs@vger.kernel.org>, <linux-api@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from
 FS_COMPR_FL/FS_ENCRYPT_FL
From: "koraynilay" <koray.fra@gmail.com>
To: "Eric Biggers" <ebiggers@kernel.org>, "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 10:30 PM CET, Eric Biggers wrote:
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
>> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
>> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?  To
> check whether a file is encrypted we already have FS_IOC_GETFLAGS,
> statx(), and FS_IOC_GET_ENCRYPTION_POLICY_EX.
>
> Also, the proposed documentation for FS_XFLAG_ENCRYPT also says it is
> for fscrypt,

Yes, sorry, I missed that detail in the flag table, I'll fix it in v8.

Thanks,
koraynilay

> yet this patchset makes ntfs return it for NTFS encrypted
> files (which are unrelated to fscrypt).  If it is intended to have a
> filesystem-specific meaning then the documentation should say so.


> - Eric



--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxhgWQAKCRDmj22qf5IG
XObXAQC1EML+WkIwRSIwpunYTDXuZGtP61IEuCtVSlgtWrUdRAEAr0ykZyqSbM9m
yXV2fYhSqXGPCMdejOai0l1IFTTvzw0=
=WXzj
-----END PGP SIGNATURE-----

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1--
