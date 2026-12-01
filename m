Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102484;
	b=mgZIqvopUH6Jo8djwwp+nt3R3jPcQ7qhRzR6IqSytNYmcj1vPKiFqcqkSgFWuPsFvDBO
	 0+KSS3Obw1N7AlvsRH0MxneY3J00Tsef/PKTSu+cgJDuKzN4IRz5SdaljdWqts7Jv8qNW
	 Eltw3ir2aiOwla/Os6PF5Cfyw8M93k+wGq+MoyzIMlMJY2z0fCa/rzspvV4wOaCNA3xI0
	 gRToPWU2gtW0XlB1QTQYf8GP6e4320t+FUppNQmhw6DcF/tvH4SEX0Hmz5eJaD8VAeyLj
	 ySFGuOks6uo8RMbimWgvevB4ATUR5Z/Gyfc0pFUAxsPlWHCf+jLcqTHxofu7iFp7Gdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=D8R5UPxA8MudPA9hPW8czJamgbG179+8XjrO+dj4pCI=;
	b=sELSbsKWmqicDci8XX/JgMarAzLvSvYd1LLJCJ3f1pKMQTGQ+TExme5GSI8h5DnUTlld
	 zOiEo2xb4k88VNAfhmzYA1kjQWzzAyCz1bQ2t/9yqyeVGDy5F9lUxjmyMVHgNmrDOXN9j
	 EdqNvczdVi8ZG9sH6ugJU4UpCwkwyHX6oz7xjrf1HrSzVGNhiq+DWiEQS58JbUjnMQmuC
	 m54CBTZKKKWS2kSEZp9ULaliEGJl8290wE5oIJofWXx6qAw4UOFt1NDg9SJ1/hx2oApnh
	 iB6fCbZ9e7g5OxOVIl+Hd+mnByuYTMMt7hc1yVw3fFtf4x10MslnJFTQ1Foudm7zrHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AivlYMXc;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9096E606A320
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 05:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9096E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AivlYMXc
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so7165846f8f.2
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 21:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102483; x=1796707283; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D8R5UPxA8MudPA9hPW8czJamgbG179+8XjrO+dj4pCI=;
        b=AivlYMXcASlnSng0YUpaantuZI7d1WvS1KNkTILkoD/tUC86D1vRO5j3bxTk7riivJ
         xmCJkgGV779OWNyKsesHY2kEzv0d5WrDsTw/kZxmJAYHp8v/L9eYtl/z8qtjuin277pP
         X1ctcKh8k7vHLD3fQGStoo7PvzEa8CAAPLu5nwhtgjJcobGV22Ve96y1L1JuXHf5dhsL
         qbuvVnRL7IyeOlnB0ogBt3gd2MRC5/bhVXFQ3ALzCCrpZOmO0noWeY22JrNj4+Rf0EzN
         ZjwtkmD/0sEAQ+DGKZy0LkpmcSWtXQ5I87Jwyo9EwDE6QVXwVytYRhEMRCcw32FNV3kd
         nFpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102483; x=1796707283;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D8R5UPxA8MudPA9hPW8czJamgbG179+8XjrO+dj4pCI=;
        b=EeeigJvG30JerE3kKIPcYuJpIk+TXujpuS3D0TLDOHmCEa29YdznA239smkrNlh0HI
         O/N+6zvoGwfe8f5JvKuhUz4gjNlbw5FIMdShlvfoaJNlxkBKdRJ41Spb4TRp5OOG6G03
         oaTrPuvuxAF63pojGD8ok6/kMpSJXxFIvLE+lt5WBj1MiVUiGTpBZsU0KKTiSzjSuCol
         53tNeNS4N1rVX+BD1ggkDFv6WogGi/AnjUz89mIB+9hjAyhTLJoKlVV4hhVj1kbNqdMT
         01GnKW79d/OUz765o1xdbVv28q+fH/bSleZBwXin8n5ll7Zqgdh7wf9uede+aM2/Kcv/
         8YUQ==
X-Forwarded-Encrypted: i=1; AL+hErGhPD1yTKeMYt9eGHI2BN4PCi8l+t9la/RX3hh4vVXf3CrKUxtIBhmqdhZvpFBv3xuJUqN8/WsLPFk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+03g/kCtEzYBJmt3hvFZ/+QuNtrwzF3NJZegbDO9XdBjTCf0KR
	zkisziiejfG5YmImawGIWhzytd6lYIIDebdhTUf4mN2lb/rHb8oIRGUg
X-Gm-Gg: AZFdTZe44IskmcrHWgsivYaLFTteHtTzpwdz+2kEhExuW48EG7qHEtQ4Rbyxa9bn1df
	4Z7yzZ9891+TU+K6G6D4+WKiZhg49noMxZPsO4e92KE3btAovCxojggJEtxDRj4NtVqO34dxQMn
	d8MN/VVraEm12kXPjlmNHYbjmExqwfP5jbbRJxrj0IewHx1XjRdJPAET/g2jDNaPO4Ew3IUPNSR
	Ftt00YRzH0qTsLi9EMSc/rGNuBcYBxxtbcyhuXI8PM+Y39UNqb0JLqGCZ+EehClOw8H1imLgbM3
	J6Rkp6h+wmhHDarheNWZ5TYbLdcDJ8RIdt4UQtI5AwiHkGHutjM71w2UQolY9NWRkNci6k5Q1kc
	fkJoIxA/twxFU1wx8JLWtE7Fym4ohgP5vltXfmRBKfJJx9A1S2nckOS5fYHv4TODHGdfzwuPHL8
	H9uKd+79/EKyAIX9nqWm1xAkaHCeyabQXLfBI6u8uKWfyTWtXapjpp3ir7lzIGrKsumAwU7w5Zd
	pL+o8KG/RCVytrwJNUc6QI9bzoeOJPNp1T0q3sVPla4nRpDjUACSTCbSmnCash5j7YnLSVBajFF
	uw6eI+8hgZa9og8VJYpBjn7xZoYfcyw6PqwR1pWVyjVjH8dUCY7Z6S8HURJxGaMTMSQfjQiZWV7
	Qmb0kcbkL+1HRwFKNZJVfG8nFN3mrL604P6uRvD30BiOVmqsc8PhjQFZdvwTsD8k1SNhYKOTeJv
	/iW7W8RX7X/GY=
X-Received: by 2002:a05:6000:111:b0:490:71a7:6f51 with SMTP id ffacd0b85a97d-4abb4c7aab0mr54406945f8f.45.1796102482712;
        Mon, 30 Nov 2026 21:21:22 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm63642036f8f.25.2026.11.30.21.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:21:22 -0800 (PST)
Date: Tue, 1 Dec 2026 08:21:18 +0300
From: Dan Carpenter <error27@gmail.com>
To: Chuck Lever <cel@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>, Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>, Hyunsol Mun <muumthf@gmail.com>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org, stable@vger.kernel.org,
	bobtobabz@gmail.com
Subject: Re: [PATCH] SUNRPC: make XDR_QUADLEN() overflow-safe
Message-ID: <aw5ZTv-bq-2uV1VK@stanley.mountain>
References: <20261130083340.226981-1-muumthf@gmail.com>
 <179606512378.2626950.14565901368079658376.b4-ty@b4>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179606512378.2626950.14565901368079658376.b4-ty@b4>

On Mon, Nov 30, 2026 at 01:58:51PM -0500, Chuck Lever wrote:
> On Mon, 30 Nov 2026 17:33:39 +0900, Hyunsol Mun wrote:
> > XDR_QUADLEN() rounds a byte count up by adding three before dividing
> > by four. On 32-bit systems, a length near UINT_MAX wraps the addition
> > and can produce a zero word count. __xdr_inline_decode() then accepts
> > the length without advancing the stream because its bounds checks
> > operate on the wrapped result.
> > 
> > A malformed NFSv4 SETATTR request can supply UINT_MAX as the
> > FATTR4_OWNER length. The zero word count bypasses the XDR bounds check,
> > after which NFSD passes the original length to its name-to-ID mapper
> > and attempts an oversized copy into a fixed-size stack buffer.
> > 
> > [...]
> 
> Applied to nfsd-testing, thanks!
> 
> [1/1] SUNRPC: make XDR_QUADLEN() overflow-safe
>       commit: f61d4acd903a15bff7302f4aaa056f4c43d74858

Hooray!

regards,
dan carpenter

