Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925268;
	b=svikoiueBSj3Pi+vvnE7FrJg8R7c9I5L59SCgemuZe+zS2v6Fa5FXijCldPt0HAYmQTB
	 8ssTntiIgUS/rsuQ5p5dpmXk0KXAEEr6GoMAWK4MsPx48hz7uk54HCYi1aPANpsTuW0N5
	 HNeoNlFaC2Mwnb42yHeFKdfHtb8s0EfBKrP26bwGQ9hzSjNL3bqZP2nPAOF5SFyIsZl0B
	 EbWB9oVEcllKo2Ix4WBckAvaVj4REIfAJpywRcoQQo+JN+rqb1fKWahZPlpwgu7JuWY9p
	 4oazpPBXvgQqtGlqR4RQ8wGUeSXaLvpIZ3OtpIJRX3F4U7AbNQvdElAlGc5leu4ca/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925268;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=EtgZ95cB4NjZeXZVcRCIhqrDIiZZKROQzAbWdbkcRtAOc1yUAPkqlfTqsf1r/Q4U7P40
	 hBRgpiSabzbAciFcbgW+ZPhLUmCqoGY29ZVlsr5Wh/1sZ27SIY6ZIGuFDAvlmgnXv+tu1
	 77qVu7LgTuPSudGrwldQ5Qo7/jAVnv9K6fB0PzkraWswwF6YkU5fb8mGnxOv4NwsjgG/P
	 4BkwdeTlM+YGmUbwPNRVNnLqd5p4qxfA66hinX5IyUy3jjrCOcj11AoqluGtJfLGvuAwJ
	 B+5EaX6kG8MoXJ0JP7rEAFGMbMaBw0xjCWQKoUcIiSXPgizIJ32bzziX7cCupd5/fqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16D5606A31A;
	Tue, 22 Dec 2026 07:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id CFD1068D1C; Tue, 22 Dec 2026 08:41:04 +0100 (CET)
Date: Tue, 22 Dec 2026 08:41:04 +0100
From: Christoph Hellwig <hch@lst.de>
To: VeroFess <coderzeng@gmail.com>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
	Christoph Hellwig <hch@lst.de>, Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>, linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] pnfs/blocklayout: Bound recursive volume expansion
 during deviceid parse
Message-ID: <20261222074104.GC9653@lst.de>
References: <20261214104059.215469-1-coderzeng@gmail.com> <20261214104059.215469-4-coderzeng@gmail.com>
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
In-Reply-To: <20261214104059.215469-4-coderzeng@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

