Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074430;
	b=GsLAW/YWf3PluDR934uUfaxukipCyQSEz5mDCPPH44SQuVRlRm1PmufwrFZ0niRZ3F9G
	 jSW3XxFXHMrGNzlGR4K1TpYESmji0zLxUZP09s8SOVT5SSbY9U3K+MwCf+CtSvjNXmd8c
	 GPtxBC8Dw2JBJ2pPfcYNGaNm1bRQ9MoYCuSP54cpwRscLri7exVoKQA371MHOQ2pJPkKt
	 jrz0HCH2D+Mpn1Ui2qrnjFTdnM1wz+10IcY6jye0BbxzqO9EXAQM2cVzkJ8P2heiFq86R
	 zEsDlaH7XwlSGpgS9KT82MsxUOYEXE8mL48WwxW7nJ/mwOIBfgc3qRysrb1Fkms7D5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=VOVt5vxkHO/vrrIl9lHgTqd7JOi9o8xdKi7EXzwIo64=;
	b=ggbc97VmETO3OkcPf4Y5aeXHC0x+4JByMm9cUaktB7Q3o8A55NyRt9ts8vcUFIZwKwvX
	 6D6Qoya631lGq8iuOhp7GzrOPPkrlqUlE/AOoJWaGaH6AndXRG88Gk56EVAv10mLu6uKA
	 CFG+Q7NAbsQWUJtyRqFu3D8fsuEm+jjLt8+p4B9PUl1IzehyXlqpoVpv+YAZXv9+0CAu7
	 rSHNc5x4KPF4TbLgmKxQGJDCTRGcJiKjurrcBf6p1Re9GtLHcyyNzaHvceFdYI8OyNcrP
	 rGdCYLTB4aIMgtlkb7lHy7xaZr/cvcTaUiaDm8bdojSPXtBILNu3FfFWqQp78pTjpBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=MsDollFO;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB565606A320
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 21:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB565606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=MsDollFO
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4d3dc583029so1371908fac.0
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 13:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796074429; x=1796679229; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VOVt5vxkHO/vrrIl9lHgTqd7JOi9o8xdKi7EXzwIo64=;
        b=MsDollFOxHs78oy/xizn6FXOveOPHNSDgAZfljqQ8TEHyctgq+ZOfd9Dlo4+xejzRF
         JzZn/xC2b+SkxDlURwdjeG7nX5Cv9Wbzdv38zjnUH094XHJG67y5Qz5AQFLMEswsQqNg
         5+YnDFoPwERZwLDf7F5vffdD+Pd4RIYId4VJ/mXRpimyJBedyyKc9YTEMBaZhwJyhl2f
         726XxEbDVjZXXP5ZuO1zR+0m1s8qt+RV7z30/q0/eA0P94YKhmuO0I8d9jRWFXCoY8ek
         wEtmruAyefI7Hkfh934RrepmztpBpOPnf0slnDgWt5kxjiJ+6FypRwXy2tk3OHU8paNz
         /vWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074429; x=1796679229;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VOVt5vxkHO/vrrIl9lHgTqd7JOi9o8xdKi7EXzwIo64=;
        b=FFsWsyZTauTbxgv1iaiaFC8WFlItuxbArkD/UyeyMnOBxd/L22LukK8g9kE1GGlr+J
         THxc2Fvvt2IhNfxgIbyvJKs7TZnsFcbyTMk23IHJEcCVe1J3fl3IL6hqrkkfpBFnCtqu
         8hDB/xoBMHjeRaeRiQ3y9mthJH/V6uuFJrjxe2rNL1pRZGnj8gg+hg9IruSaaRJYZ83L
         BbIi3wVVqW3EMUzkiNRVeZfWYjTCNtTweTcnl40mwsce8vpuoy4FV7ZFiwphQYRZbUI1
         hUu9MacuQp+kbTumw2fr/TlzwY0yrqnMiBH++0j0k7ahBXGNVkg0eZU7AwwKY7xTbA8C
         UJPQ==
X-Forwarded-Encrypted: i=1; AL+hErHYP8W7yHNDE9WUU0e26SHc9HsSNxFkKqRXJZdLqQi5I+SO5q9EflLeW6CFTdhA6ThhTR0QltZ70kc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d9EO3FKw+prBTdau1XkRwfnXKs377aVZfBJNi8hXfmGlOaJd4
	pzaN5KWRMEQ/BGqsSHo+1IqeLFg4EKPR0eFjIz/H0GfLas/34sdKO53KJscvKFS2hqbPC7D8Iww
	G5f17
X-Gm-Gg: AZFdTZfAc1uMFwSqKRfOSjhs4x34fWSqvq+SiqCYuabGubswA485j9whZ3c4WKfldL4
	MU7bL4jztIdyvKNnFHWm4bDzTmzpm02D6876xjiw/sy+U0SxvlH+HXGGkApnZ6tLfD7NF9E7ijV
	1BTBRZAX2/zpEozPUgckfuiFclPL0xKm6VOfXudpxBcM/kswOk0/2ZccbVEllUJPgOoJh3f4HaQ
	G61w0ttMqJtvLU6IzrBg4JH2v4SWV777msU6ujahh/3lnSDkTeNZvar4ut6SvrcQlqlwJbipXYr
	y613Yr7sM/9hiX2W0pBruRCFm5sNpkgApojrck88UDKwe9wnrYsAbZIxmNdlRbxuNbRcV/4z6Co
	WHtlgWfBdUW1YZ5olU8mSM3Nmev2NTqR5ECp0kev4MPyXnij2QLifEiJOfvlUIIvMcRDyOoMIYT
	yv5mshT2R80Y9o41S+N5BDB+YodTJlRWpUI7Dz7JlMGIA0q5uccbUe6jwJvmb4jeqhV1JV1s8oK
	f4TD2fzy92x4V72r/fBra+4zY5/Lje4XSpxnlH2tChPAJABR68Yz7Y44qXqDbVU5VY6rTdFqN6F
	q3LTCtkFtMG0kvkkXTVqY2ILU6hdczDR9v08TEkTpoc/W1o9
X-Received: by 2002:a05:6870:e125:b0:4bf:8f2a:27c4 with SMTP id 586e51a60fabf-4cb1725c738mr15959533fac.47.1796074428610;
        Mon, 30 Nov 2026 13:33:48 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61081159sm29784288fac.15.2026.11.30.13.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:33:47 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>
Cc: Benjamin Coddington <ben.coddington@hammerspace.com>,
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH v3 6/6] pNFS/flexfiles: write through the MDS while a
 recalled layout drains
Date: Mon, 30 Nov 2026 16:33:44 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <CC46B6FC-61BD-49D1-821F-DD082ADE4745@hammerspace.com>
In-Reply-To: <0447ba2305bb3857646a372f7bd10eb3b69e6837.camel@kernel.org>
References: <cover.1793627813.git.bcodding@hammerspace.com>
 <237de8be8f7a6bb082e381da0b83a192f1ba91e8.1793627813.git.bcodding@hammerspace.com>
 <0447ba2305bb3857646a372f7bd10eb3b69e6837.camel@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 28 Nov 2026, at 18:56, Trond Myklebust wrote:
> NACK to this one...
>
> Killing metadata server performance just because you can't be bothered
> to wait is unacceptable.

OK, I'll drop it.

Ben
