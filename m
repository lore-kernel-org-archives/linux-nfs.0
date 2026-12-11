Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004722;
	b=ke/Q0yMijpDbmXylZzJVFgozs2jrNnwVkdB1ShftU15bdb5qbw7T4hF/Fmm5YjDFAhDV
	 6f8WZSZd2DFu66Pp7ISTMfwchAz1jpi4G4w97lPr9GgJUaAbLPAaafVBFFJZEjYwlVTrO
	 e8vnP4PtB8hUv4rlUEdxohRVFe8Cm7FboFCGaUIU27TYe64+4RUvrWL20Wcl+ZZhY7QWo
	 oZIcT5+Xc1+kbQLJMvxOmVrYjcGn0yDX8quvUbk6Wqc2NygefieB5z2yfSsDvVpXpNFFy
	 DDX7zpkZMm4RV4ASnebHFUEbIbdY/urYEcM6NZj7w/fq4t0MqfFk3XHuG+tU6gEONCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004722;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=ezMubP8aX7pA8CA+MqzQJR8EwsHztM7hN62QIrmrh+j7kM6RbfF596Q9r1q5Ra63tiNz
	 HA+OsEgw376zVMRnFeA17GyTjwQ8hmF26qIsflAzGbO6C3Ccj539vJmdCxm/XCBcGrXtU
	 Ij9BU3kF0/9KTKro74LLqi6TUUwH04Rh56nXOPNQ41SXIJlgWHypcNEV19y0DHXSohRed
	 g0fOLprLo7M/VK7pCZvZS2bKTxY5OUa8v2WcS5fU4l446XW+mvpTe7T9fkkyPxUUTmXxx
	 aVCoXi2iFUSId1Ji7XaLuzdxvRVIniMymAgfTicYAF0YwneAiJ1vaOr2f1wk/yOeeTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CkCv41i6;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2071D606A31A;
	Fri, 11 Dec 2026 15:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2071D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CkCv41i6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=CkCv41i67iNsp74zlOcy1l9mry
	ofrV6i75IpBBNZKYWFhaiwgABtLZ34DxSLOJfea8ts4f718x8wA57QqXguHwWt4S6E2CAlzt01YC/
	s8ceoZRwYcPhk/otgoSrdBhjGUidN9zOsVcOvKQbj0XYvc/nG2vJ+tfu/4XNTkVZH4d/xmAotLZE6
	vtaHvbejy2qQMt81fVet53ecHLhkqEkp9PXO8+7Lux2/glC+e2r4oRR0QcBEw3aX3TYHyeIpHnQLi
	uxFr5y92AslZR2gTS9o/7rZHQUlu6t9uEMkyz3E8gI2LaWyO1vUK5k/GnwBf08CTk2w8EHXILHOvo
	srANXKug==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc317-00000001F2E-2dz0;
	Fri, 11 Dec 2026 15:58:41 +0000
Date: Fri, 11 Dec 2026 07:58:41 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH] pnfs/blocklayout: check the volume indices in a device
 address
Message-ID: <axwdsQ9UKJ-_9B_D@infradead.org>
References: <20261207170716.2905979-1-piyus@iiitd.ac.in>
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
In-Reply-To: <20261207170716.2905979-1-piyus@iiitd.ac.in>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

