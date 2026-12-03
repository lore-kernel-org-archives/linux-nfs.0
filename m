Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289728;
	b=FrbJfh0p9+5+DdRH8ww7ftWFzMAzp60irvark7zeOHk9qE+GB8J73cr9M0emBJ7yYy4b
	 rRtEW9xPELn4vkQlO50acb5OlXzv7N5vBl7ffzdXhqNh35AP2fgV1fyVTu/itUIux+BcL
	 bxgum220oKtLuOV+EN1TSPEkCuNI63a3k9E/0x8xOlf+myM/X9+NuXMaFZSjRuo4VaOfQ
	 tOCy8RHYGF1xOK+3+GnMPAHwx5XyBGSZfpaXe+FejsYFjIesm2wH1Cnq+HqUFMJ5X6aTP
	 z87vyRXHU+oYz+qed9S+DXCRbIGdsndW/s1f/V3YRz6IqTS6zR0gRa2zUpMiP+rQIHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289728;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=A6p0zkubaU42I+Gd5shcJw6MuWN7eH5+G8Xe09dOZYM=;
	b=JSxnd+qCudtpmZ1CPwSFyQGHShBCYI6dlLwznn2apCGg/JWHArnvMPuJsUFmPNIxaUYX
	 acEdOVsLCqx1PTnYbsqVPASv7dmqaiYqV7ybayyShDqpmHVw+t570fPKkEb4duNKdzbHY
	 nDv/CpBa5ts/9ylDcj1CC8+0AjKH3QJJjtQUdQfx25ENMjZMsUCzjg3/0MR/eS028/JJY
	 1yma55I4TwHuvp2Sy7U7iH9qWVdsogsc4jJppigVrPlVEFoH0ARZw8hRIM9QSdO3kt8bS
	 3St9qWl2aGc0lyrgWJre4PdAmeTFhmXmyquZtI6bWqu5L1ChGciA3ngK1H/c2ij/vXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uyb31lrN;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1B0606A332;
	Thu,  3 Dec 2026 09:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B1B0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uyb31lrN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=A6p0zkubaU42I+Gd5shcJw6MuWN7eH5+G8Xe09dOZYM=; b=Uyb31lrNVdTS2wJmluBaXu7U2F
	uHOhz0ypGDbaOfL5UdMhg03g8Fj5ej37sYFMm+bKpkHy3s3PujXUVCHLdi6fK8DDFLRIMUf/O7nu+
	BmmqF8fFsQ6DF700qBKZQ6q7sB8xmKFs3iDOxzcucOm3W1MinqwqNY7YWVA09Ee3siM5cl6mQrajh
	ArpQvv/v1Ploy8zOcd7aQYGUEXy2djxY7Vr3Hnb+7ZO3qBxmiacSiTEreH1TqZJtOsIEJkdK1EWyl
	PAECV2/1nq3mKwp2QUHsesZGm5fehCFIHSb4/93zuF74XvwHLBUx65TBvruqwXnrVaz9I8TF3vVUf
	SRYYRw3Q==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ30w-0000000DyF0-0VNy;
	Thu, 03 Dec 2026 09:22:06 +0000
Date: Thu, 3 Dec 2026 01:22:06 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Mike Snitzer <snitzer@hammerspace.com>
Cc: Jan Kara <jack@suse.cz>, Matthew Wilcox <willy@infradead.org>,
	Christian Brauner <brauner@kernel.org>, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH v12 0/7] mm, iomap, NFSD: stop DONTCACHE writes reading
 back shared pages
Message-ID: <axE0vh_NJDG_pSM_@infradead.org>
References: <20261112190911.84702-1-snitzer@kernel.org>
 <iushs6l3mjqkq65srej4gevaf2oeazy5j5miaipy6yxscetzjd@d4ti4qgbhman>
 <avtr9YaUNyjGHk4h@kernel.org>
 <axCkYqYo0E4DzscV@hammerspace.com>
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
In-Reply-To: <axCkYqYo0E4DzscV@hammerspace.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Hi Mike,

even when you drop me from the recipients list, all my points about
forcing this benchmarketing code onto the kernel still stand.

