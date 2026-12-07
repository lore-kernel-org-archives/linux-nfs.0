Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644526;
	b=jSlATUG2BSOqxA2m5EdF1eCoNHStVPzVLsXbI5dn6dWwyFDF0xj6OsNKWm8WBoHnsmh2
	 L6OHwLCdw/FHwpJ+fXlcnD9RhMYfAYOhV36XEzKP5qJIuIQcdik0Uud5tsSTgfefsmPxX
	 qs3hK+3jMOSALdHQgZWYbxsLnv9pjpptWfxUUuWjQVDg+sjbISG5MY5FUjwGmCM36gJBe
	 N05IMSClwQtkxtRR45IoBL1RxK+liC4BGxauQbC4qb//zTQmrB/BwcHLXIWAvovqQYOdc
	 u5ujsmSkxsfiKnBk7+0+Qyjcc/fJ0/QWm3sjdp2L+t95Y3dZzFtmCNblgScoIJ1swvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date:Message-ID;
	bh=e5kWsMISPypO9fQjLjVU4ScBBTx7E8PyIusqL1f65XQ=;
	b=RDXnQfdjAHjT4vaNoowtGCV43g6EHBKNig8lM5RDfjR5ZFk0eSy4Y0eG/Ofn3NfQUlUO
	 U44xtYrsQ2Ne9SyteS+BxsTtRj8nWfSKpFHVfaRbn/3LyEXyyXh1vz8OifOG2uJmbBazg
	 oR67pqxOdxSc2K+DhVGq9p+3fpi3Dbmetyq9xe44u9eq6Rr8yMLO0i+ebC++lYM7qIVZ6
	 Bl0rJmIMO2rTU6YBZ+i6b/gGASYW4qiIipchC6JA9gFwQUkdSBfrgcdv1H+J9/RI+30m+
	 fI34eJPxR2bbFJwRXAaiq+Tgm0ADY/Y8kQU5pT1I1nelauKZVW2XY/GSbE99gIyYU/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZCjJULU;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746B5606A322
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 11:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746B5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZCjJULU
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f046b0adc0so21427455ad.1
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 03:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644526; x=1797249326; darn=vger.kernel.org;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e5kWsMISPypO9fQjLjVU4ScBBTx7E8PyIusqL1f65XQ=;
        b=DZCjJULUJDugU0mZCe0WSOv5o81NddlyUdk3uonWUWzrEBGQiYLmtGYXYxdwaGwYty
         uxYD39ha0zuSyhnL/xwokV/9bmmTBTBXEGldvbTap92Z/u3htSZfpD6K0ge1VzVwVsvs
         QEufuVHe9EPaEDF/ZkRIyjeuqWIC8un8JGQmBj8QMuYbUSjrKHbCJIf72DZoT2ZM/wP9
         hN2Sr1tKXmUL/NGz2/malohnrnRubu0Osq2prXKL0Kq4NhPj+EPJH+Tz8287I46Ezj2b
         zsWUPrjP7PkiUjAFKtnFvvGJKwP+DTKHYfDh08gTaKU6y8rDiAN5s4TOlFmQl/aewiXQ
         O/Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644526; x=1797249326;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5kWsMISPypO9fQjLjVU4ScBBTx7E8PyIusqL1f65XQ=;
        b=AYJLe/RKaVPgUlKGBreqzdNjGzfMO4h2DZJite+m8ijSRxJyq/DxxHgFz7T3R5z5US
         Jb7XvgXwpmWVNkpgLtHNpxRRN/CTQ2R/TRM22WYLbWtPQLkuc0+RM8OjqrKV/y1frXjF
         uc19ZW+aZmYWzBx59f7s9yAB+QQw1qFuqG7TyxWEBAZfYGXt4y9lbSZ1j86ufBE3OCWM
         7CfZaXKoVoOGr3zoKrvklEID3K+/U98xq1PXHtKvMRHM1QxImt/EiAyg5KZk3VPlEQmV
         8KLCVo0P3EMk+dI631vYaXOtsWBDhy5dXlw/Qciph5Y5rHveJEbLMqHKRbRA5PQAJCNo
         9EYA==
X-Forwarded-Encrypted: i=1; AL+hErHGeNCcRvB82yr46RV6PjF7O1WvjAVzHYlndvTFmkJ1vqfU12J8bJ7uFGAbDe7d0FOZu3tLbQBLq6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVexWxU8+5KyyJs/plCVrIoPEd1X7hSDz1CCwRrFZJvU1b61Ww
	fQ4MvmHicXR4QBB3u/8MrQAQ4W3Z36kNIZgNVP8FO2rqFK0gMf70ZoRhA4KBAQNsnhvBTA==
X-Gm-Gg: AZFdTZdVKm/CRpWUnuSgog3OSYddcr2qRIBCvZpPcJNbhQjF4AQ3JqCX9pLA3INMBXA
	5M7ftHHMaMkjxtXJVHhW1hs2ACJa7WgSu5l8lQKYoYbt8C5tu18a8YFdz5i6umWzrD8V3yoqQkw
	NUEBzMoOiX7h6SKD8Cv5zpxPhMKSyvnIaqmBpazhP2o1m8FcWzRbgjd0hWlfKoEByIDPUba5NRl
	bHJ0hPn1xYZQKgUJEOFu0fAH5m79V/P2V4Gn3jSZcl66pm02Rkfub63VbaoVa03mdJo031lf7fT
	znIhyJs0eVOUCSbPpLZqQyHejia2bnZ+VcY8+oCqo2pYXSWZy3/A9MGX7DIHndEhmPDFEATOp3G
	xcH2p3LyMpcsWsQhUUG3MWtbHdsfTtwiT+kj/yTCTMpzo4GozIkTFRBeW40bagP0YrEtVcwEaHU
	ktSr+YCD34tvKTaA3aE9otGrebQ/KwSUv8VyqEILB3gbt4WmuUHuKo86UvSoRoaOr0cUGZJwCZa
	iDsMa/IujWNntzAXOn5yqjSK+mlzRXzhqBuvOYw/p+P81nWKrtwcCtIXTXnvY7TsI1lKvzjSTaJ
	PArPVJMHpYlNEdK0wJivF7Ne/Lrzi7B8Uot0y9buNOSl7VquiOHQ7wmbl0hb2T6s
X-Received: by 2002:a17:903:46cd:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f1ba16ba0fmr91828335ad.15.1796644525566;
        Mon, 07 Dec 2026 03:55:25 -0800 (PST)
Received: from DaejunLaptop.localdomain ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm48934385ad.13.2026.12.07.03.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:55:25 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com, Chuck Lever <cel@kernel.org>,
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
 Tom Talpey <tom@talpey.com>, Carlos Maiolino <cem@kernel.org>,
 Amir Goldstein <amir73il@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>,
 Dave Chinner <dgc@kernel.org>, Sergey Bashirov <sergeybashirov@gmail.com>,
 Christian Brauner <brauner@kernel.org>, linux-nfs@vger.kernel.org,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] exportfs, xfs, nfsd: map a whole pNFS block layout
 in one ->map_blocks call
In-Reply-To: <20261201082114.GC26856@lst.de>
References: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com>
 <20261201082114.GC26856@lst.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 20:55:16 +0900
Message-ID: <179664451664.3.13114189307625651250@gmail.com>

On Tue, Dec 01, 2026 at 09:21:14AM +0100, Christoph Hellwig wrote:
> On Thu, Nov 26, 2026 at 10:52:24AM +0900, Daejun Park via B4 Relay wrote:
[...]
> Can you supply a git tree with all the base patches applied?  Right now
> I have a bit of a hard time getting everything together..

Sure, here it is:

  https://github.com/Daejun7Park/linux.git xfs-nfsd-map-blocks-v2

The tip is db9554c06019. It is nfsd-testing at 6f174a0eca19 with four
patches on top: the two fixes posted separately (nfsd max file size,
xfs delalloc past EOF) and v2 1/2 and 2/2. The other two fixes are
already in that nfsd-testing.

The xfs fix in this tree is the posted v1, without the changes you asked
for. I will answer your comments on 1/2 and 2/2 separately.

Best regards,
Daejun
