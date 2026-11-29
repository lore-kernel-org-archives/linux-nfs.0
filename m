Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920461;
	b=Fd3wtJiDUm4XXQXClOWc4uQJmDFfkbBDsTV4bxLqkbQjwWMuaE6jGkXyFuWOFaCo6b1c
	 7Xygb8pAzune5b4Z/QpcrxcvVZnkXwIzlBQ+k3KGCjfP2p7XgdxCWz4fGE9yjBveesvVl
	 4dExPsEsfFv2WAQY54kNqs0nm6Z30WkqxeY+NUXP+5skm3F92CmHiQJVCuvQV6thVh3Lf
	 ypwAJBZLAHKk0vfZB5FE2+icumP52HmEuAudC36QAu7veiEiq+tptg7c+h4ydrIBfm+YO
	 hkm2k61s6rZHXKUgXAvuzQ6LDXELTkbHOErO25yMBrvHGH5Pu+PVPBFPv1hGMB5gG+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
	b=REbEwo3YQiHj84JVBzvBqqm0lXPU5YcJGj1NFsbxzxwOdCPpew9C96ibR/L9Seh9aV+g
	 5UIq4J0zcwQGtYbm5YY7wUmAsaA6KZAXmikLLLKSSv+spW8t6xdvi7KMareMV6D2/BbZu
	 qyJYViyEhL/4ETnffOe1iuBGNmKarBxz8xUrNDP5L0ykrfAVkm3J8nSOuFix6OH8rnR2D
	 sQ4NpDn0LGv8dEKlbBNXcp8frBFVmCWhVgtAB6YE+nGMqHD0oWEPyjLaYG7V3myJKjgc6
	 znPh1vCSVRPmfPJPMtdgm25Zlya1H3guGIr6ORdG2o0ZjzsZQ+7vSyE5pIm4vfKDw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="td3/sl7A";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AE2606A32A
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 02:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17AE2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=td3/sl7A
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso44502f8f.3
        for <linux-nfs@vger.kernel.org>; Sat, 28 Nov 2026 18:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920459; x=1796525259; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=td3/sl7A+WXuvoEEo3h2Z9rc6FUdbuWy0Ivlw2vEzRaO7nupoRNHidLn23X0Jx/IyX
         dAyrka2FGwvYNYJQLyzdeL9/vUr6f98tPF8fsCcwR7iuJoFfJHldLROzB94/CDglD1Wa
         MSx6XCK2UHna/xJVwHUG/YbJY9qKXJXiIX+qBzc+gPkrSBxvt/cjPpijFYK1sFXB7KqP
         5GKNjtsIi2XpeqXNWZyukNIscIVYzxQHgDZ8k/Gag/BFS4bk9HX3glHC0fu+MC9JZ171
         jm9crWQfiRn+ults2Jo8ZWSUhdaQ/91LFzm9iEIEZnhmaPz9eRUmzoX3OgiIxDQao6Tj
         Bocw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920459; x=1796525259;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=NV4hk4vsUpnCoUweD0YsrbXmG6vfJygMjcGUqb16Zy4DgwBLDaYmMXunNT+WlUdDqd
         9ZwzzwjLoQJs45rDDzk/vzejUCf8BgJqC/q3+UpMglhyoLJICPrrWMC9cq+iNR+EUW67
         76CYRyfcJjaihavVRo9KbmT8r5t0907k1woZwtqOxQGWb/4qOFatttR+2rBPAzbmzQ3G
         IUxL8/hHq/THVB/KhrZWYhLCP59rPLlhNrrYK7XZz9lLPWXhvIF3aA8vB//m8uE8Uywv
         9aLk4n8xjfDJtT9SV5thvBa89mFyA076pa1fCbeWISFoGZ+zcjixeS3jCB91R1Rfr+IC
         2xHg==
X-Forwarded-Encrypted: i=1; AL+hErFBuyTBfkYOITUz4tj2dpDyLlkYmUQ6H7pDeAAr501e4/6LdMTbaI6r4djmw4EKgcRsJ2y1nAY+wWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+abz+NjACDnN4jKQQ4I1G/9y5g241UU0WXNGTK3xvsN6Mi88wI
	h6vI0sVWnGMQSISeD7hK6db2Md7/lbKPa/VN6sfcq9G8XGOr70IFCtdL
X-Gm-Gg: AZFdTZfII1CuZEh25c7zXrZCYfWJAuuGLPEq/HWesw1rIui8MX7v4jGo9TT86kM/j3Y
	4PySqGCnf+jlQfTXZEbrtQYMHg/yQfF1QuTxkfGrMEEOuEyum65hDePf8n5+eiskiRKwFxh6TWr
	gWtvQ7MVHmyAqGzYlTeW6LLoTzHWDBsVcuclgjkX8VwPLQkLMRXC7cy6H9yJaawWxpmT8XOPa8P
	sEqGrKJ/W+9Dt/xate/dENe7CD3bkTHNDvs8n4Me86jMXyBYbTsmot+vojzxuU8Wgq5wmwwMr+w
	QOMT4igtOOLnQzvo5CCM2bBhPQO4sZUKd6mYYt2TArsc5Cu4HBC6VWjakuRIPJO39a4Lqv0+GQE
	cqtU1boMZDTtw3dXM1uKPTfnghuKBQUIOesY3RwV2O08FAvKTQrTeN3o5q0GHQcqQWpRu7ROqvf
	3XekyU9oYuu8KMlQPTWrOJz4Cxby2BYTkzvLnkioYcnWpwQCvErmkoHYxR78O93hqT+yLsMsBlC
	zxznit6mMTKIruqdZc7yYNOoUe85gY7/6To9f2fixcHWExfOZKE2YEctVn5ZX31UbKkb0oaIjsj
	2FPImaN0itJoCmXvkujgfWPHu6WsozzCy40saJKYbbHWepD4OU5NTHBlao6U4/PZ0EvP7Oe0iwl
	0cBE=
X-Received: by 2002:a05:6000:188b:b0:4af:e519:cce8 with SMTP id ffacd0b85a97d-4afe519cf4fmr48254184f8f.34.1795920459360;
        Sat, 28 Nov 2026 18:47:39 -0800 (PST)
Received: from localhost (93-38-122-106.ip70.fastwebnet.it. [93.38.122.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm64385658f8f.14.2026.11.28.18.47.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 18:47:38 -0800 (PST)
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
 boundary=2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 03:47:30 +0100
Message-Id: <DN7CO169EDVY.1EYSF07L5VNGK@gmail.com>
Subject: Re: [PATCH v3 0/5] Add f*_xflags_{rw,ro}_mask flags to the fileattr
 API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Namjae Jeon"
 <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Eric Biggers" <ebiggers@kernel.org>, "Theodore Y
 . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Chuck Lever" <cel@kernel.org>, "Jeff Layton"
 <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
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
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

...
> [4]: https://koraynilay.neocities.org/linuxdocs/fileattr

And of course I had to forget something.

https://koraynilay.neocities.org/vfs-masks/fileattr
				 ^^^^^^^^^ correct link for [4].

> [5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
...

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawuSQgAKCRDmj22qf5IG
XGkRAPsEQIKTw9jQMSOJEVyq+lWPDBymiyIaGRxCy4XCrSCNhAEA6qucYhcj65pp
AV+gigiVTqiLvrc72bQitX3xl08o9AQ=
=/3QR
-----END PGP SIGNATURE-----

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44--
