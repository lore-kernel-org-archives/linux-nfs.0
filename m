Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853065;
	b=t5cPv96LxFiUtvbXDExhLT1Kmi0DFU6L3RNUuFw8NaONW+AwxUbosA1cnTKycFeiPWrG
	 DVn/ck1hFGI9O7Ope8OZs9jM/p0+ihxxFeHq5qxIWZp8dJBCjk/6F5meIJhyTguln2ol7
	 pK1uhS7S0/ENSRaeTiplZNHzIkYU4Ugyx/6rQeYhIHteS/oHJFpZeZ/G2S+1ZyW3RVCJm
	 +nOr38cABx2q1u8degHtHIZqkhCvAFCj7OB9ZrPW3gGHUywuAh+0Zv92ZHmodLnMw5sHD
	 qjRxrfEO82nb1PuKtqcAKL5bGsHcKHcvYH+l9TiShQ8nHKYmthuqRO2Eq4VYhSGu+og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853065;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rd5R8xOXBxCXFaHIa1eQEQrgJ2rS9WNcXAgt7Nx3Enc=;
	b=qd7Ng7V2BzWDwhVaWthgdDp5gDjOATHzBRE9sEJUHQaRDRrZLk768Xt5RTVruCfHhNPE
	 D7yuDNhAZqf8g43EenP0qpEymFqcDUn51Al9UQIPg7gd0CbhUINIHzGKQdfjqFxewzMVw
	 pH6U1v8NL6aFArOu0N/oZrnxKRdfo0T1waVd/a1O8beFCXFICxR8AoTYHtT2m+5LCUJ7A
	 tjRSD5R/MgDcmGeHffF42hjsNGL7s82CBQYspN3HQYQX1zik1HGWmbRtkO/6qxiEyf98i
	 i4+DpCOcbEx5YyrEvWjq/K5q57wRF7kxe0LjkOzVZ5aBk7tSg5LGBWLZ5NlIoK/YbMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfGRu4QC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AC7606A31A;
	Wed,  9 Dec 2026 21:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KfGRu4QC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAAE71F0092B;
	Wed,  9 Dec 2026 21:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796853065;
	bh=rd5R8xOXBxCXFaHIa1eQEQrgJ2rS9WNcXAgt7Nx3Enc=;
	h=From:To:Cc:Subject:Date;
	b=KfGRu4QCd9f278UeI4/UJ/+vLRDz6kKlI0/zzwC4xnlSxh9Ir+IA0+/w07qYYFJlB
	 p80AXTkDHz2DF5jDtAcXrwzPqoVAgxuZfLl+ikrO9VOHEe4pOYWzRsp7Sd/NQydJSi
	 T+DDoZepjl3620rVBuS3NMqboCzPQmKtJubzuoBbFQWR0vzAktav3NPxEEkCFwUdzi
	 B/GGCJ7rIacA6AsU7Q3GtdUJIVXIrM7GZtEETPI/nOQF1h0PCkDinTGjVwjhw3iZdS
	 CUfH3K3vGFeSR0bfEBMhXAzj5Cdf2mWTzV4H5sCUBDl6qgzaeHqAAqxLnFMQvVNAn+
	 FePArl8jyYfGA==
From: Chuck Lever <cel@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	<linux-nfs@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [GIT PULL] One last NFSD fix for v7.4-rc
Date: Wed,  9 Dec 2026 16:51:03 -0500
Message-ID: <20261209215103.707765-1-cel@kernel.org>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The following changes since commit 3e9497e1bf0c4c8b7257ce4f749315ec5c81244b:

  NFSD: Check the entered export on a mount crossing (2026-11-29 20:17:01 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/cel/linux.git tags/nfsd-7.4-3

for you to fetch changes up to 2d775f3bede520b963e0321c89f8d2a63465d42d:

  nfsd: don't block on a file lease while holding the parent lock (2026-12-06 19:17:22 -0500)

----------------------------------------------------------------
nfsd-7.4 fixes:

Issues reported with v7.4-rc:
- Remove a lease wait unintentionally introduced in 7.4-rc

----------------------------------------------------------------
Zhan Xusheng (1):
      nfsd: don't block on a file lease while holding the parent lock

 fs/nfsd/nfs4proc.c | 50 +++++++++++++++++++++++++++++++++-----------------
 1 file changed, 33 insertions(+), 17 deletions(-)
