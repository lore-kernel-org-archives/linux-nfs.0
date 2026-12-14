Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238309;
	b=SE3UJ/pdy6ucPjmpXS1lOhTahKK3nwYD24xjb30xfUTuDGAIMLtAQJbm3yGDI5sgEdIM
	 XBp2OdE6vIQ80daSu27HAsp0rQW3e3VHSeV1rmUNE+Q/cJTgWqqdNxUzZXCvXzdGDBsSF
	 HBJ5pI96U0AEaKutNraE/85YPJHWL5PgNZjJGYXaKC4q+kZFUEMVcb/6juvft1UzaoAgY
	 2A9ucEsSD2Z5iSL8h2uz/CQys8Hvj4voSabepG6+Qbs5oEdyb4Nmd8z+2XapWHkQacnCb
	 MsewCLTjq7NpYMEMgatuxXNp36KRoE1QE/6zug+cYCmNLv3rOMFfRdV4jpYkIi0WqGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238309;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=cm4usfbXaxAfPeMjiUwcKdo6pNZ9XKmTLCQ8AvRXDEw=;
	b=PBWk3v20TZbbt2kR0Ly648k3AoY2MoaZKpz1z2D4zQxLnPb3BM2pwres3u9PowBLY5yL
	 gZ80n/QGNc8yZTI0ZkI/vbtPPgKFeYSt7UDfcNX/IdYyCGMFdYCrvrXtDKtdOxo3Cz6U4
	 TYc3oYZsM5mmwrq9eD+m/by4517o+IkmI2HuiaZrDq6MxlvJFaJXPo/aCPxy1NrIUqxcs
	 zNYrVGfltrlU45xwM7nrFgivxOI2MA/CIaDHb/I7wU7o7rZWUDE5Jf5rjKTJvz01D7Hl+
	 8nqWkKvrChnCt6Py8uGm8fCb2UKvEtW8PigGT7f6sOY0ETZjk0i3XNfWASBY9E2kBRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LmCgGzLS;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C58606A31D
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 08:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LmCgGzLS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=cm4usfbXaxAfPeMjiUwcKdo6pNZ9XKmTLCQ8AvRXDEw=; b=LmCgGzLSOhr/ZG0wAIiJu89jxd
	yEZUYYoiNMP8JIQSiULQ0KlCnJZ79JwbQt/Ol540GN1xgTMiEHF9+rWDjkniwE+rFcjf7TFxtRXaP
	KkE5K6bcAVG5ildKDRdQD0/D3uxRr2D/XOt/5385eMhSGpgUM9HhYhhNYKlPuAx6EKrYmbFGiYlIQ
	/IHAWt8H08SGxxPE0OlYqtXy0TuCsrwif4p9eEs4N1WB97870GBICU+R7C32H/p3dctzqR9xvJEkB
	AFB3exSZjqKqHeZ9Xl1TyAVqoSrOqrZI2VAxpBhbePAsZmo+EQtXp04apVy/Hky4DzvAZFiqyawBu
	L6xgDnuQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1me-00000006leT-2kLR;
	Mon, 14 Dec 2026 08:51:48 +0000
Date: Mon, 14 Dec 2026 00:51:48 -0800
From: Christoph Hellwig <hch@infradead.org>
To: ericyunlinchiang via Bugspray Bot <bugbot@kernel.org>
Cc: anna@kernel.org, trondmy@kernel.org, cel@kernel.org,
	linux-nfs@vger.kernel.org, jlayton@kernel.org
Subject: Re: NFSv4 client: statx() returns EINVAL after readdir on same
 directory (kernel 7.0.0)
Message-ID: <ax-uJODR3129wUz1@infradead.org>
References: <20261203-b221261c0-40c5a906b999@bugzilla.kernel.org>
 <20261211-b221261c5-8c3c5d4a68fc@bugzilla.kernel.org>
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
In-Reply-To: <20261211-b221261c5-8c3c5d4a68fc@bugzilla.kernel.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Please stop spamming the kernel list/bugzilla with out of tree and
illegal to redistribute configurations.

